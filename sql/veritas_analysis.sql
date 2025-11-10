-- שלב 1: ניתוח פרוטוקולים

select proto,
count(*) as event_count
from veritas_data_set
group by proto
order by event_count Desc

-- שלב1.2:
select proto,
count(*) as event_count
from veritas_data_set
group by proto
order by event_count Desc
limit 2


-- שלב 2: ניתוח נפח תעבורה לפי פרוטוקול
select proto,
sum(sbytes+dbytes) as sum_proto
from veritas_data_set
group by proto
order by sum_proto desc


-- שלב 2.2:
select proto,
avg(sbytes+dbytes) as avg_bytes
from veritas_data_set
group by proto
order by avg_bytes desc
limit 1

ממצאי השאילתא - פרוטוקולTCP הוא בעל נפח התעבורה בממוצע הגדול ביותר,
 שכן יש היגיון מאחורי זה מאחר וב-TCP יש שימוש באישור קבלה,
 ובכך על כל שליחה יש גם קבלה מה שמגדיל את התעבורה בכל אירוע ומעלה את ממוצע הבייטים
 לכן הגיוני ש- TCP יהיה אחראי לנפח התעבורה הממוצע הגדול ביותר, בניגוד לפרוקוטולים אחרים הפועלים ללא בקרה ולא כוללים שליחת אישורים .
 
 
--שלב 3.  ניתוח Ratio
select id,
(sbytes / (dbytes + 1)) as ratio
from veritas_data_set
order by ratio desc
limit 5

-- שלב 4.  השוואת Ratio  בין פרוטוקולים

select proto ,
avg(sbytes / (dbytes + 1)) as avg_ratio
from veritas_data_set
where proto in('tcp','udp')
group by proto

--שלב 4.2 :
להביא מהמחברת

 
 --שלב 5. ניתוח תעבורה לפי סוג תקיפה )Category Attack)
 select attack_cat,
avg(spkts) as avg_spkts,
avg(dpkts) as avg_dpkts
from veritas_data_set
group by attack_cat
order by avg_spkts desc

--שלב 5.2 : 

ניתן לראות שהתקיפה בעלת הממוצע שליחה הגבוה ביותר היא Exploits עם 21.6008, וומוצע הקבלה שלה הוא13.2789 
והתקיפה בעלת הממוצע קבלת הגבוה ביותר היא Worms  עם24.5556, ממוצע השליחה שלה הוא 10.4444
אחריהן יש את התקיפות 	Normal	עם 13.9651 שליחה,ו- 15.0672  קבלה
	DoS	עם 14.2912 שליחה,ו- 13.2503 קבלה
	שהן יחסית יותר מאוזנות בשליחה וההוצאה שלהן
	ניתן להסיק שכאשר השליחה גבוהה מאוד יש פחות קבלה 
	וגם בהתאם ההפך 
	כאשר יש קבלה גבוה מאוד יש פחות שליחה 
	
	ניתן לראות כי התקיפה בעלת ממוצע השליחה הגבוה ביותר היא Exploits, עם ממוצע שליחה של ≈21.6 וממוצע קבלה של ≈13.3.
לעומתה, התקיפה בעלת ממוצע הקבלה הגבוה ביותר היא Worms, עם ממוצע קבלה של ≈24.6 וממוצע שליחה של ≈10.4.
לאחריהן נצפות התקיפות Normal ו־DoS, עם ממוצעים מאוזנים יותר בין שליחה וקבלה (≈14–15 בכל כיוון).

הסקה:
נראה כי כאשר כמות השליחה גבוהה במיוחד — כמות הקבלה נוטה להיות נמוכה יותר, ולהפך.
כלומר, קיימת השפעה הפוכה בין כמות הנתונים הנשלחים לבין כמות הנתונים המתקבלים.
תופעה זו הגיונית מבחינה טכנית:
תקיפות “תוקפניות” (כמו Exploits) שולחות כמות גדולה של חבילות מבלי לקבל מענה רב,
בעוד תקיפות שמערבות תקשורת דו־כיוונית (כמו Worms) מאופיינות ביותר תעבורה נכנסת.

-- שלב 6.  שירותים נפוצים בתעבורת תקיפה
select service ,
count(*) as attack_count 
from veritas_data_set 
where label=1
group by service 
order by attack_count desc

--שלב 6.2
select service ,
count(*) as attack_count 
from veritas_data_set 
where label=1
group by service 
order by attack_count desc 
limit 5
