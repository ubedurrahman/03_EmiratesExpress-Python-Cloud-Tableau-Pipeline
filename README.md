
# 🚀 EmiratesExpress UAE Operations, ETL & SLA Analytics Pipeline
Author: Md Ubed Ur Rahman

Tech Stack: Python (Pandas, NumPy) • Cloud Data Warehousing (Snowflake / AWS Athena ANSI SQL) • Tableau Public

## 📌 1. Business Context & End-to-End Architecture

EmiratesExpress is a multi-emirate quick-commerce and last-mile delivery platform operating across Dubai, Abu Dhabi, Sharjah, and Ajman. This project demonstrates an end-to-end modern analytics workflow—ingesting 1,235 raw operational order logs, automating data quality cleansing in Python, modeling unit economics in Cloud SQL, and delivering an interactive executive SLA dashboard in Tableau Public:
Raw Messy Logs (1,235 rows) ➔ Python Pandas ETL Pipeline ➔ Clean Production CSV (1,185 rows) ➔ Snowflake / AWS SQL & Tableau Public Dashboard

## 🐍 2. Automated Python Data Cleaning & Feature Engineering (01_emirates_express_etl_pipeline.ipynb)

Built a reproducible Pandas & NumPy data-wrangling pipeline to resolve real-world ingestion anomalies before loading into BI and cloud storage:
• Deduplication & Anomaly Filtering: Stripped 35 duplicate Order_ID logs and purged 15 corrupted negative-value order records (Order_Value_AED <= 0).
• Entity Standardization: Normalized inconsistent city/emirate strings ("DXB", "dubai ", "SHJ", "abu dhabi") into canonical UAE emirate names (Dubai, Abu Dhabi, Sharjah, Ajman).
• Missing-Value Imputation & Outlier Clamping: Imputed null Customer_Rating values using category-level medians, standardized missing Payment_Method tags, and clamped unrealistic delivery duration outliers (12–120 mins).
• KPI Feature Engineering: Calculated Net_Margin_AED (Order_Value_AED - Delivery_Cost_AED), SLA_Status (On-Time <=45m vs. SLA Breach >45m), and basket value tiers (Standard, Mid-Value, High-Value).

## ☁️ 3. Cloud Data Warehouse Analytics (02_snowflake_aws_analytics.sql)

Engineered ANSI-compliant analytical queries designed for Snowflake and AWS Athena to evaluate regional profitability and checkout behavior:
• Emirate Unit Economics & SLA Compliance: Aggregates gross revenue (AED), net delivery margin, average delivery minutes, and SLA Breach % across UAE emirates.
• Payment Mode & BNPL Basket Analysis: Compares order volume, Average Order Value (AOV), and CSAT scores across Apple Pay, Credit Card, Tabby BNPL, and Cash on Delivery (COD).

## 📊 4. Interactive Executive Dashboard (Tableau Public)

Published a live interactive executive dashboard enabling leadership to monitor gross AED revenue, SLA breach ratios across emirates, and monthly category velocity:

👉 **[View Live Interactive Dashboard on Tableau Public](https://public.tableau.com/views/EmiratesExpressUAEOperationsDashboard/EmiratesExpressUAEOperationsSLAExecutiveDashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**
