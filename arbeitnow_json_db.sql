USE arbeitnow_etl_db;
SHOW TABLES;

DESCRIBE arbeitnow_etl_db;

ALTER TABLE arbeitnow_etl_db
ADD COLUMN remote_bool TINYINT(1);

SET SQL_SAFE_UPDATES=0;

UPDATE arbeitnow_etl_db SET remote_bool=CASE
WHEN LOWER(remote)="true" THEN 1
ELSE 0
END;

ALTER TABLE arbeitnow_etl_db DROP COLUMN remote;

ALTER TABLE arbeitnow_etl_db RENAME COLUMN remote_bool TO remote;


ALTER TABLE arbeitnow_etl_db
MODIFY COLUMN created_at BIGINT;

ALTER TABLE arbeitnow_etl_db
ADD COLUMN created_at_fixed DATETIME;

SET SQL_SAFE_UPDATES=0;

UPDATE arbeitnow_etl_db
SET created_at_fixed = FROM_UNIXTIME(created_at);

ALTER TABLE arbeitnow_etl_db
DROP COLUMN created_at,
CHANGE created_at_fixed created_at DATETIME;

SELECT * FROM arbeitnow_etl_db;

SELECT title,company_name FROM arbeitnow_etl_db;

SELECT * FROM arbeitnow_etl_db WHERE remote=TRUE;

SELECT * FROM arbeitnow_etl_db WHERE location
LIKE '%GERMANY%';

SELECT COUNT(*) AS total_jobs FROM arbeitnow_etl_db;

SELECT DISTINCT job_types FROM arbeitnow_etl_db;

SELECT * FROM arbeitnow_etl_db WHERE
company_name="Siemens";

SELECT * FROM arbeitnow_etl_db ORDER BY
created_at DESC LIMIT 1;

SELECT * FROM arbeitnow_etl_db WHERE
title LIKE '%Engineer%';

SELECT COUNT(*) AS remote_jobs FROM
arbeitnow_etl_db WHERE remote=TRUE;

SELECT company_name,COUNT(*) AS total_jobs
FROM arbeitnow_etl_db GROUP BY company_name
ORDER BY total_jobs DESC;

SELECT company_name,COUNT(*) AS total_jobs
FROM arbeitnow_etl_db GROUP BY company_name
HAVING COUNT(*)>3;

SELECT location,COUNT(*) AS job_count
FROM arbeitnow_etl_db GROUP BY location
ORDER BY job_count DESC;

SELECT * FROM arbeitnow_etl_db WHERE
title LIKE '%Python%';

SELECT * FROM arbeitnow_etl_db WHERE
created_at>=NOW()-INTERVAL 30 DAY;

SELECT AVG(LENGTH(tags)-LENGTH(REPLACE(tags,',','')) +1)
AS avg_tags FROM arbeitnow_etl_db;

SELECT title, url FROM arbeitnow_etl_db;

SELECT job_types, COUNT(*) AS total FROM
arbeitnow_etl_db GROUP BY job_types;

SELECT company_name,title,location FROM arbeitnow_etl_db
WHERE remote=TRUE AND location LIKE'%Germany%';

SELECT * FROM (
SELECT company_name,title,created_at,ROW_NUMBER() OVER
(PARTITION BY company_name ORDER BY created_at DESC)
AS rn FROM arbeitnow_etl_db 
) ranked
WHERE rn<=5;

CREATE VIEW remote_jobs_view
AS SELECT * FROM arbeitnow_etl_db WHERE remote=TRUE;

SELECT * FROM remote_jobs_view;

CREATE INDEX idx_company_name ON
arbeitnow_etl_db(company_name(50));

SELECT DISTINCT company_name FROM arbeitnow_etl_db;

SELECT company_name, COUNT(*) AS total_jobs
FROM arbeitnow_etl_db
GROUP BY company_name
HAVING COUNT(*) = (
    SELECT MAX(job_count)
    FROM (
        SELECT COUNT(*) AS job_count FROM arbeitnow_etl_db GROUP BY company_name
    ) t
);

DELIMITER //
CREATE PROCEDURE SearchJobs(IN keyword VARCHAR(50))
BEGIN
    SELECT * FROM arbeitnow_etl_db
    WHERE title LIKE CONCAT('%', keyword, '%')
       OR description LIKE CONCAT('%', keyword, '%');
END //
DELIMITER ;

CALL SearchJobs('Python');

WITH job_cte AS (
    SELECT company_name, COUNT(*) AS total_jobs
    FROM arbeitnow_etl_db
    GROUP BY company_name
)
SELECT AVG(total_jobs) AS avg_per_company FROM job_cte;

SELECT company_name
FROM arbeitnow_etl_db
GROUP BY company_name
HAVING SUM(remote = TRUE) > 0 AND SUM(remote = FALSE) > 0;

SELECT title, location, created_at,
       RANK() OVER (PARTITION BY location ORDER BY created_at DESC) AS rank_per_location
FROM arbeitnow_etl_db;

SELECT YEAR(created_at) AS year, MONTH(created_at) AS month, COUNT(*) AS total
FROM arbeitnow_etl_db
GROUP BY year, month
ORDER BY year DESC, month DESC;










 


