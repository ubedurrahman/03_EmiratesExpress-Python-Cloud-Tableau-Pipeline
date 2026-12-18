/* ============================================================================
   snowflake_aws_analytics.sql
   Target Warehouse: Snowflake / AWS Athena (ANSI SQL)
   Project: EmiratesExpress UAE Quick-Commerce & Logistics Analytics
   ============================================================================ */

-- 1. Emirate-Level Unit Economics & SLA Breach Rate
SELECT 
    Emirate,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Order_Value_AED), 2) AS Gross_Revenue_AED,
    ROUND(SUM(Net_Margin_AED), 2) AS Total_Net_Margin_AED,
    ROUND(AVG(Delivery_Minutes), 1) AS Avg_Delivery_Mins,
    ROUND(
        100.0 * SUM(CASE WHEN SLA_Status = 'SLA Breach (>45m)' THEN 1 ELSE 0 END) / COUNT(*), 
        2
    ) AS SLA_Breach_Pct
FROM EMIRATES_DB.ANALYTICS.CLEAN_ORDERS
GROUP BY Emirate
ORDER BY Gross_Revenue_AED DESC;

-- 2. Payment Method Adoption & Average Basket Size (Tabby BNPL vs. Cards vs. COD)
SELECT 
    Payment_Method,
    Order_Tier,
    COUNT(Order_ID) AS Order_Volume,
    ROUND(AVG(Order_Value_AED), 2) AS Avg_Order_Value_AED,
    ROUND(AVG(Customer_Rating), 2) AS Avg_CSAT_Score
FROM EMIRATES_DB.ANALYTICS.CLEAN_ORDERS
GROUP BY Payment_Method, Order_Tier
ORDER BY Payment_Method, Order_Volume DESC;
