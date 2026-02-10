-- =============================================
-- Enterprise FP&A SQL Backend
-- Project: Budget vs Actual Analytics
-- Database: fpa_project
-- =============================================

-- =============================================
-- 1. TABLE STRUCTURE
-- =============================================

DROP TABLE IF EXISTS budgets CASCADE;
DROP TABLE IF EXISTS actuals CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE budgets (
    year INTEGER,
    month VARCHAR(10),
    department VARCHAR(50),
    budget NUMERIC
);

CREATE TABLE actuals (
    year INTEGER,
    month VARCHAR(10),
    department VARCHAR(50),
    actual NUMERIC
);

-- =============================================
-- 2. DATA LOAD (Adjust File Path If Needed)
-- =============================================

COPY budgets(year, month, department, budget)
FROM 'C:/Projects/Enterprise-Financial-Control-FP&A/data_raw/budgets.csv'
DELIMITER ','
CSV HEADER;

COPY actuals(year, month, department, actual)
FROM 'C:/Projects/Enterprise-Financial-Control-FP&A/data_raw/actuals.csv'
DELIMITER ','
CSV HEADER;

-- =============================================
-- 3. DETAIL VARIANCE ANALYSIS
-- =============================================

SELECT
    b.year,
    b.month,
    b.department,
    b.budget,
    a.actual,
    (a.actual - b.budget) AS variance,
    ROUND(
        (a.actual - b.budget) / b.budget * 100,
        2
    ) AS variance_percent
FROM budgets b
JOIN actuals a
    ON b.year = a.year
    AND b.month = a.month
    AND b.department = a.department
ORDER BY b.month, b.department;

-- =============================================
-- 4. DEPARTMENT SUMMARY
-- =============================================

SELECT
    department,
    SUM(budget) AS total_budget,
    SUM(actual) AS total_actual,
    SUM(actual - budget) AS total_variance,
    ROUND(
        SUM(actual - budget) / SUM(budget) * 100,
        2
    ) AS variance_percent
FROM budgets b
JOIN actuals a
    USING (year, month, department)
GROUP BY department
ORDER BY total_variance DESC;

-- =============================================
-- 5. COMPANY SUMMARY
-- =============================================

SELECT
    SUM(budget) AS company_budget,
    SUM(actual) AS company_actual,
    SUM(actual - budget) AS company_variance,
    ROUND(
        SUM(actual - budget) / SUM(budget) * 100,
        2
    ) AS company_variance_percent
FROM budgets b
JOIN actuals a
    USING (year, month, department);

-- =============================================
-- 6. MONTHLY TREND ANALYSIS
-- =============================================

SELECT
    month,
    SUM(budget) AS total_budget,
    SUM(actual) AS total_actual,
    SUM(actual - budget) AS variance
FROM budgets b
JOIN actuals a
    USING (year, month, department)
GROUP BY month
ORDER BY month;
