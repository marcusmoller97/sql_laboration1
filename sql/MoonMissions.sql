-- MoonMissions
--  Uppgift 1
use laboration1;
DROP TABLE IF EXISTS successful_mission;
CREATE TABLE successful_mission AS
SELECT *
FROM moon_mission
WHERE outcome = 'Successful';

SELECT *
FROM successful_mission;

-- Uppgift 2
ALTER TABLE successful_mission
    MODIFY COLUMN mission_id SMALLINT PRIMARY KEY AUTO_INCREMENT;

DESCRIBE successful_mission;

-- Uppgift 3
UPDATE successful_mission
SET operator = REPLACE(operator, ' ', '')
WHERE operator LIKE '% %';

UPDATE moon_mission
SET operator = REPLACE(operator, ' ', '')
WHERE operator LIKE '% %';

SELECT *
FROM successful_mission;
SELECT *
FROM moon_mission;

-- Uppgift 4
DELETE
FROM successful_mission
WHERE launch_date > '2010-01-01';
SELECT *
FROM successful_mission;

-- Uppgift 5
SELECT *,
       CONCAT(first_name, ' ', last_name) as name,
       IF(
               (CAST(SUBSTRING(ssn, LENGTH(ssn) - 1, 1) AS UNSIGNED) % 2) = 0,
               'female',
               'male'
       )                                  as gender
FROM account;

-- Uppgift 6
DELETE
FROM account
WHERE CAST(SUBSTRING(ssn, 1, 2) AS UNSIGNED) < 70
  AND (CAST(SUBSTRING(ssn, LENGTH(ssn) - 1, 1) AS UNSIGNED) % 2) = 0;

SELECT *
FROM account;

-- Uppgift 7
SELECT IF(
               (CAST(SUBSTRING(REPLACE(ssn, '-', ''), LENGTH(REPLACE(ssn, '-', '')) - 1, 1) AS UNSIGNED) % 2) = 0,
               'female',
               'male'
       ) AS gender,
       ROUND(AVG(
                     TIMESTAMPDIFF(
                         YEAR,
                             STR_TO_DATE(
                                     CASE
                                         WHEN CAST(SUBSTRING(REPLACE(ssn, '-', ''), 1, 2) AS UNSIGNED) <=
                                         RIGHT(YEAR(CURDATE()), 2)
                                         THEN CONCAT('20', SUBSTRING(REPLACE(ssn, '-', ''), 1, 6))
                                         ELSE CONCAT('19', SUBSTRING(REPLACE(ssn, '-', ''), 1, 6))
                                         END,
                                     '%Y%m%d'
                             ), CURDATE())
             ), 1) AS average_age
FROM account
GROUP BY gender;
