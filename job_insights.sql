create database salaries;

use salaries;

select * from ds_salaries;

SELECT * FROM ds_salaries WHERE job_title IS NULL OR salary IS NULL;

UPDATE ds_salaries
SET experience_level = 
  CASE experience_level
    WHEN 'EN' THEN 'Entry'
    WHEN 'MI' THEN 'Mid'
    WHEN 'SE' THEN 'Senior'
    WHEN 'EX' THEN 'Executive'
    ELSE experience_level
  END;
  
UPDATE ds_salaries
SET company_size =
  CASE company_size
    WHEN 'S' THEN 'Small'
    WHEN 'M' THEN 'Medium'
    WHEN 'L' THEN 'Large'
    ELSE company_size
  END;
  
  
  
SELECT job_title, company_location, ROUND(AVG(salary_in_usd), 2) AS avg_salary
FROM ds_salaries
GROUP BY job_title, company_location
ORDER BY avg_salary DESC;

SELECT experience_level, COUNT(*) AS count_roles,
       ROUND(AVG(salary_in_usd), 2) AS avg_salary
FROM ds_salaries
GROUP BY experience_level
ORDER BY avg_salary DESC;

SELECT job_title, ROUND(AVG(salary_in_usd), 2) AS avg_salary
FROM ds_salaries
GROUP BY job_title
ORDER BY avg_salary DESC
LIMIT 10;

SELECT * FROM ds_salaries;

