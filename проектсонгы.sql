RENAME TABLE 
`customer_info.xlsx - query_for_abt_customerinfo_0002` 
TO customer_info;

RENAME TABLE 
`transactions_info.xlsx - transactions` 
TO transactions;

SELECT * FROM customer_info LIMIT 5;

SELECT *
FROM transactions t
JOIN customer_info c 
ON t.ID_client = c.customer_id
LIMIT 10; 

SELECT SUM(amount) AS total_revenue
FROM transactions;

SELECT COUNT(DISTINCT ID_client) AS total_clients
FROM transactions;

DESCRIBE customer_info;

SELECT *
FROM transactions t
JOIN customer_info c 
ON t.ID_client = c.Id_client
LIMIT 10;

DESCRIBE transactions;

FROM transactions;



SELECT *
FROM transactions t
JOIN customer_info c 
ON t.ID_client = c.Id_client
LIMIT 10;

SELECT SUM(Sum_payment) AS total_revenue
FROM transactions;

SELECT COUNT(DISTINCT ID_client) AS total_clients
FROM transactions;

SELECT COUNT(*) AS total_transactions
FROM transactions;

SELECT c.Gender, SUM(t.Sum_payment) AS total_spent
FROM transactions t
JOIN customer_info c 
ON t.ID_client = c.Id_client
GROUP BY c.Gender;


SELECT ID_client
FROM transactions
GROUP BY ID_client
HAVING COUNT(DISTINCT DATE_FORMAT(date_new, '%Y-%m')) = 12;


SELECT 
    ID_client,
    AVG(Sum_payment) AS avg_check,
    COUNT(*) AS total_operations,
    SUM(Sum_payment)/12 AS avg_monthly_spent
FROM transactions
GROUP BY ID_client;


SELECT 
    DATE_FORMAT(date_new, '%Y-%m') AS month,
    AVG(Sum_payment) AS avg_check
FROM transactions
GROUP BY month;


SELECT 
    DATE_FORMAT(date_new, '%Y-%m') AS month,
    COUNT(*) AS total_operations
FROM transactions
GROUP BY month;


SELECT 
    DATE_FORMAT(date_new, '%Y-%m') AS month,
    COUNT(DISTINCT ID_client) AS total_clients
FROM transactions
GROUP BY month;


SELECT 
    DATE_FORMAT(date_new, '%Y-%m') AS month,
    COUNT(*) / (SELECT COUNT(*) FROM transactions) AS share_operations
FROM transactions
GROUP BY month;


SELECT 
    DATE_FORMAT(t.date_new, '%Y-%m') AS month,
    c.Gender,
    COUNT(*) AS operations,
    SUM(t.Sum_payment) AS total_spent
FROM transactions t
JOIN customer_info c 
ON t.ID_client = c.Id_client
GROUP BY month, c.Gender;


SELECT 
    CASE 
        WHEN Age IS NULL THEN 'NA'
        WHEN Age < 20 THEN '0-19'
        WHEN Age < 30 THEN '20-29'
        WHEN Age < 40 THEN '30-39'
        WHEN Age < 50 THEN '40-49'
        WHEN Age < 60 THEN '50-59'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS operations,
    SUM(Sum_payment) AS total_spent
FROM transactions t
JOIN customer_info c 
ON t.ID_client = c.Id_client
GROUP BY age_group;


SELECT 
    DATE_FORMAT(date_new, '%Y-%m') AS month,
    SUM(Sum_payment) / (SELECT SUM(Sum_payment) FROM transactions) AS share_amount
FROM transactions
GROUP BY month;


SELECT 
    DATE_FORMAT(t.date_new, '%Y-%m') AS month,
    c.Gender,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY DATE_FORMAT(t.date_new, '%Y-%m')) AS percent_operations
FROM transactions t
JOIN customer_info c 
ON t.ID_client = c.Id_client
GROUP BY month, c.Gender;


SELECT 
    QUARTER(t.date_new) AS quarter,
    CASE 
        WHEN Age IS NULL THEN 'NA'
        WHEN Age < 20 THEN '0-19'
        WHEN Age < 30 THEN '20-29'
        WHEN Age < 40 THEN '30-39'
        WHEN Age < 50 THEN '40-49'
        WHEN Age < 60 THEN '50-59'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS operations,
    AVG(Sum_payment) AS avg_spent
FROM transactions t
JOIN customer_info c 
ON t.ID_client = c.Id_client
GROUP BY quarter, age_group;