-- כמה אירועים יש מכל פרוטוקול
SELECT 
    proto, label, 
    COUNT(*) AS event_count
FROM veritas_data_set
GROUP BY proto, label
ORDER BY proto, label;


-- השוואת נתוני תעבורה בין אירועים 
select label,
avg(sbytes) as avg_sbytes,
avg(dbytes) as avg_dbytes,
avg(spkts) as avg_spkts,
avg(dpkts) as avg_dpkts,
avg(dur) as avg_duration,
avg(rate) as avg_rate
from veritas_data_set
group by label 


-- השוואת ratio  
select label , 
avg(sbytes/ dbytes + 1) as avg_ratio
from veritas_data_set
group by label


--השוואת קטגוריות תקיפה 
select attack_cat,
avg(sbytes) as avg_sbytes,
avg(dbytes) as avg_dbytes,
avg(spkts) as avg_spkts,
avg(dpkts) as avg_dpkts,
avg(dur) as avg_duration,
avg(rate) as avg_rate
from veritas_data_set
where label = 1
group by attack_cat
order by avg_sbytes desc;


-- השוואת מצב חיבור 
select state, label, 
count(*) as count_event 
from veritas_data_set 
group by label,state
order by count_event desc


-- זיהוי נתונים חריגים 
SELECT id, sbytes, dbytes, spkts, dpkts, dur,label
FROM veritas_data_set
ORDER BY sbytes DESC
LIMIT 5;

SELECT id, label, ROUND(sbytes / (dbytes + 1)) AS ratio
FROM veritas_data_set
ORDER BY ratio  DESC
LIMIT 20;

SELECT 
    id,
    label,
    rate,
    dur
FROM veritas_data_set
ORDER BY rate DESC
LIMIT 10;
