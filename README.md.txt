# Enterprise Performance Analytics
### Budget vs Actual Business Analysis (2024)

---

## Project Overview

This project builds an end-to-end data analytics pipeline using structured enterprise budget vs actual data to demonstrate variance analysis, database aggregation, forecasting, and dashboard reporting.

The objective was to simulate how a data analyst transforms operational performance data into decision-ready insights using multiple tools.

---

## Business Context

Many organisations rely on budget monitoring and variance tracking to evaluate operational efficiency and financial performance.

This project demonstrates how structured enterprise data can be:

- Cleaned and validated
- Transformed into variance metrics
- Stored in a relational database
- Analysed for trend and forecast insights
- Visualised in an executive-ready dashboard

The focus is on the analytics workflow and performance measurement, not accounting compliance.

---

##Workflow & Tools

### 1️⃣ Excel - Data Cleaning & Validation
- Structured enterprise dataset into analysis-ready format
- Calculated Total Budget, Total Actual, Variance, and Variance %
- Built monthly aggregation pivot tables
- Designed executive summary sheet
- Validated calculations before database import

Excel was used as the initial data validation layer.

---

### 2️⃣ PostgreSQL - Database & Aggregation
- Designed relational schema
- Imported structured dataset
- Executed aggregation queries:
  - Monthly totals
  - Department-level summaries
  - Variance calculations
  - Percentage variance metrics
  - Validated SQL outputs against Excel model

This demonstrates database modelling and analytical querying capability.

---

### 3️⃣ Python - Statistical Trend & Forecast Analysis
Using Pandas and Scikit-learn:

- Aggregated monthly performance metrics
- Built linear regression model for trend analysis
- Generated 3-month forward projections
- Created optimistic (+5%) and pessimistic (-5%) scenarios
- Produced forecast visualisation

Python served as the computational layer for performance modelling.

---

### 4️⃣ Power BI - Dashboard Reporting
Built a structured dashboard including:

- KPI Cards (Total Budget, Total Actual, Variance, Variance %)
- Monthly Budget vs Actual trend analysis
- Department-level variance visualisation
- Conditional formatting for positive vs negative variance
- Interactive department filtering

The dashboard translates structured performance data into business-readable insights.

---

## Technical Skills Demonstrated

- Data cleaning and transformation
- Variance analysis methodology
- SQL schema design and aggregation
- Regression-based forecasting
- DAX measure creation
- Business intelligence dashboard design
- Conditional formatting logic
- Cross-tool workflow integration

---

## Architecture

Excel → PostgreSQL → Python → Power BI

This project reflects a structured data analytics workflow from raw operational dataset to executive reporting.

---

## Folder Structure

Enterprise-Financial-Control-FP&A/
- data_raw/
- excel_model/
- python/
- sql/
- powerbi/
- vba/
- docs/