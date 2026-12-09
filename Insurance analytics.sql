SHOW DATABASES;
use insurance_analytics;
SHOW TABLES;
SELECT COUNT(*) AS Total_Policies
FROM Policy_data;

SELECT
    `Status`,
    COUNT(*) AS Total_Policies
FROM Policy_data
GROUP BY `Status`;

SELECT COUNT(*) AS Total_Policies
FROM Policy_data;

SELECT SUM(`Claim Amount`) AS Total_Claim_Amount
FROM claims;

SELECT ROUND(AVG(`Coverage Amount`), 2)
       AS Average_Coverage
FROM Policy_data;


SELECT ROUND(AVG(`Premium Amount`), 2)
       AS Average_Premium
FROM Policy_data;

SELECT
    ROUND(
        SUM(CASE WHEN `Status` = 'Active'
                 THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
        2
    ) AS Active_Policy_Percentage
FROM Policy_data;


SELECT `Status`, COUNT(*) AS Total_Policies
FROM Policy_data
GROUP BY `Status`;


SELECT `Status`, COUNT(*) AS Total_Policies
FROM Policy_data
GROUP BY `Status`
ORDER BY Total_Policies DESC
LIMIT 1;

SELECT
    SUM(CASE WHEN `Status` = 'Active'
             THEN 1 ELSE 0 END) AS Active_Policies,

    SUM(CASE WHEN `Status` IN ('Lapsed', 'Terminated')
             THEN 1 ELSE 0 END) AS Inactive_Policies,

    ROUND(
        SUM(CASE WHEN `Status` = 'Active'
                 THEN 1 ELSE 0 END)
        /
        NULLIF(
            SUM(CASE WHEN `Status` IN ('Lapsed', 'Terminated')
                     THEN 1 ELSE 0 END),
            0
        ),
        2
    ) AS Active_Inactive_Ratio
FROM Policy_data;


DESCRIBE customer_information;

show tables;



