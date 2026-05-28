CREATE DATABASE healthcare_db;

USE healthcare_db;
SELECT * FROM conditions LIMIT 10;
show tables;
RENAME TABLE `condition` TO conditions;
select * from conditions limit 10;
SELECT 
    medical_condition,
    SUM(billing_amount) AS total_cost
FROM conditions c
JOIN billing b
    ON c.patient_id = b.patient_id
GROUP BY medical_condition
ORDER BY total_cost DESC;
describe billing;
ALTER TABLE billing
RENAME COLUMN `ï»¿patient_id` TO patient_id;
SELECT 
    medical_condition,
    SUM(billing_amount) AS total_cost
FROM conditions c
JOIN billing b
    ON c.patient_id = b.patient_id
GROUP BY medical_condition
ORDER BY total_cost DESC;
SELECT 
    CASE
        WHEN age < 30 THEN 'Young'
        WHEN age < 60 THEN 'Adult'
        ELSE 'Senior'
    END AS age_group,
    SUM(billing_amount) AS total_cost
FROM patients p
JOIN billing b
    ON p.patient_id = b.patient_id
GROUP BY age_group
ORDER BY total_cost DESC;
SELECT 
    hospital,
    COUNT(patient_id) AS total_patients
FROM admissions
GROUP BY hospital
ORDER BY total_patients DESC;
describe admissions;
select hospital from admissions;
Alter table admissions
RENAME COLUMN `ï»¿patient_id` TO patient_id;
SELECT 
    gender,
    AVG(billing_amount) AS avg_billing
FROM patients p
JOIN billing b
    ON p.patient_id = b.patient_id
GROUP BY gender
ORDER BY avg_billing DESC;
SELECT 
    medical_condition,
    AVG(billing_amount) AS avg_cost
FROM conditions c
JOIN billing b
    ON c.patient_id = b.patient_id
GROUP BY medical_condition
ORDER BY avg_cost DESC;
SELECT 
    admission_type,
    SUM(billing_amount) AS total_cost,
    AVG(billing_amount) AS avg_cost
FROM admissions a
JOIN billing b
    ON a.patient_id = b.patient_id
GROUP BY admission_type
ORDER BY total_cost DESC;
SELECT CASE
        WHEN age < 30 THEN 'Young'
        WHEN age < 60 THEN 'Adult'
        ELSE 'Senior'
    END AS age_group, medical_condition,
    AVG(billing_amount) AS avg_cost
FROM patients p
JOIN conditions c
    ON p.patient_id = c.patient_id
JOIN billing b
    ON p.patient_id = b.patient_id
GROUP BY age_group, medical_condition
ORDER BY avg_cost DESC;
SELECT 
medical_condition,
AVG(billing_amount) AS avg_cost
FROM conditions c
JOIN billing b
ON c.patient_id = b.patient_id
GROUP BY medical_condition
HAVING AVG(billing_amount) > 25000
ORDER BY avg_cost DESC;
SELECT 
    medical_condition,
    COUNT(*) AS patient_count
FROM conditions
GROUP BY medical_condition
HAVING COUNT(*) > 8000
ORDER BY patient_count DESC;
SELECT DISTINCT medical_condition
FROM conditions;
SELECT 
    patient_id,
    billing_amount
FROM billing
WHERE billing_amount > (
    SELECT AVG(billing_amount)
    FROM billing
);
SELECT 
    medical_condition,
    AVG(b.billing_amount) AS avg_cost
FROM conditions c
JOIN billing b
    ON c.patient_id = b.patient_id
GROUP BY medical_condition
HAVING AVG(b.billing_amount) > (
    SELECT AVG(billing_amount)
    FROM billing
);
SELECT 
c.medical_condition,
AVG(b.billing_amount) AS avg_cost
FROM patients p
JOIN conditions c
ON p.patient_id = c.patient_id
JOIN billing b
ON p.patient_id = b.patient_id
WHERE age >= 60
GROUP BY c.medical_condition
HAVING AVG(b.billing_amount) > (
SELECT AVG(billing_amount)
FROM billing)
ORDER BY avg_cost DESC;