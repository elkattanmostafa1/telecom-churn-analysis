-- 1. معدل تسرب العملاء حسب نوع العقد
SELECT 
    Contract_Type,
    COUNT(Customer_ID) AS Total_Customers,
    SUM(CAST(Churn AS INT)) AS Churned_Customers,
    ROUND(AVG(CAST(Churn AS FLOAT)) * 100, 2) AS Churn_Rate_Pct,
    ROUND(AVG(Monthly_Charges), 2) AS Avg_Monthly_Bill
FROM telecom_churn_clean
GROUP BY Contract_Type
ORDER BY Churn_Rate_Pct DESC;

-- 2. تحليل التسرب حسب مدة اشتراك العميل
SELECT 
    CASE 
        WHEN Tenure_Months < 12 THEN 'New (< 1 Year)'
        WHEN Tenure_Months BETWEEN 12 AND 36 THEN 'Mid-Term (1-3 Years)'
        ELSE 'Loyal (> 3 Years)'
    END AS Customer_Cohort,
    COUNT(Customer_ID) AS Customers,
    ROUND(AVG(CAST(Churn AS FLOAT)) * 100, 2) AS Churn_Rate_Pct
FROM telecom_churn_clean
GROUP BY 
    CASE 
        WHEN Tenure_Months < 12 THEN 'New (< 1 Year)'
        WHEN Tenure_Months BETWEEN 12 AND 36 THEN 'Mid-Term (1-3 Years)'
        ELSE 'Loyal (> 3 Years)'
    END
ORDER BY Churn_Rate_Pct DESC;
