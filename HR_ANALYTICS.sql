USE hr_analytics;

SELECT COUNT(*) AS hr1_total_rows FROM hr_1;
SELECT COUNT(*) AS hr2_total_rows FROM hr_2;

DESCRIBE hr_1;
DESCRIBE hr_2;


SELECT 
    COUNT(h1.EmployeeNumber) AS Total_Employees,
    SUM(CASE WHEN h1.Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        (SUM(CASE WHEN h1.Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(h1.EmployeeNumber), 
        2
    ) AS Attrition_Rate_Pct,
    ROUND(
        AVG(CASE WHEN h1.Gender = 'Male' AND h1.JobRole = 'Research Scientist' THEN h1.HourlyRate END), 
        2
    ) AS Male_RS_Hourly_Rate,
    ROUND(AVG(h2.MonthlyIncome), 2) AS Avg_Monthly_Income,
    ROUND(AVG(h2.TotalWorkingYears), 2) AS Avg_Working_Years
FROM hr_1 h1
INNER JOIN hr_2 h2 
    ON h1.EmployeeNumber = h2.EmployeeID;


-- KPI 1: ATTRITION RATE BY DEPARTMENT
SELECT 
    Department,
    COUNT(EmployeeNumber) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND((SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(EmployeeNumber), 2) AS Attrition_Rate_Pct
FROM hr_1
GROUP BY Department
ORDER BY Attrition_Rate_Pct DESC;


-- KPI 2: ATTRITION RATE BY MONTHLY INCOME BRACKET
SELECT 
    CASE 
        WHEN h2.MonthlyIncome <= 10000 THEN 'Up to $10k'
        WHEN h2.MonthlyIncome <= 20000 THEN '$10k - $20k'
        WHEN h2.MonthlyIncome <= 30000 THEN '$20k - $30k'
        WHEN h2.MonthlyIncome <= 40000 THEN '$30k - $40k'
        ELSE '$40k+'
    END AS Income_Bracket,
    COUNT(h1.EmployeeNumber) AS Total_Employees,
    SUM(CASE WHEN h1.Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND((SUM(CASE WHEN h1.Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(h1.EmployeeNumber), 2) AS Attrition_Rate_Pct
FROM hr_1 h1
INNER JOIN hr_2 h2 ON h1.EmployeeNumber = h2.EmployeeID
GROUP BY Income_Bracket
ORDER BY MIN(h2.MonthlyIncome);


-- KPI 3: AVG. WORKING YEARS BY DEPARTMENT
SELECT 
    h1.Department,
    ROUND(AVG(h2.TotalWorkingYears), 2) AS Avg_Working_Years
FROM hr_1 h1
INNER JOIN hr_2 h2 ON h1.EmployeeNumber = h2.EmployeeID
GROUP BY h1.Department
ORDER BY Avg_Working_Years DESC;


-- KPI 4: ATTRITION TREND BY YEARS SINCE LAST PROMOTION
SELECT 
    h2.YearsSinceLastPromotion,
    COUNT(h1.EmployeeNumber) AS Total_Employees,
    SUM(CASE WHEN h1.Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND((SUM(CASE WHEN h1.Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0) / COUNT(h1.EmployeeNumber), 2) AS Attrition_Rate_Pct
FROM hr_1 h1
INNER JOIN hr_2 h2 ON h1.EmployeeNumber = h2.EmployeeID
GROUP BY h2.YearsSinceLastPromotion
ORDER BY h2.YearsSinceLastPromotion ASC;


-- KPI 5: WORK-LIFE BALANCE SCORE BY JOB ROLE
SELECT 
    h1.JobRole,
    ROUND(AVG(h2.WorkLifeBalance), 3) AS Avg_Work_Life_Balance
FROM hr_1 h1
INNER JOIN hr_2 h2 ON h1.EmployeeNumber = h2.EmployeeID
GROUP BY h1.JobRole
ORDER BY Avg_Work_Life_Balance DESC;


-- KPI 6: ATTRITION SPLIT (YES VS. NO)
SELECT 
    Attrition,
    COUNT(EmployeeNumber) AS Employee_Count,
    ROUND((COUNT(EmployeeNumber) * 100.0) / (SELECT COUNT(*) FROM hr_1), 2) AS Percentage_Share
FROM hr_1
GROUP BY Attrition
ORDER BY Employee_Count DESC;


































