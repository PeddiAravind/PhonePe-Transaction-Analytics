use sales_db;
select * from phonepe;
describe phonepe;
select count(*) as totalrecords from phonepe;
select Transaction_ID ,count(*) as totalrecords from phonepe group  by Transaction_ID having count(*)>1;
SELECT

# Executive KPIs

SUM(Transaction_ID IS NULL) AS TransactionID_Nulls,
SUM(Transaction_Date IS NULL) AS Date_Nulls,
SUM(Transaction_Time IS NULL) AS Time_Nulls,
SUM(UPI_App IS NULL) AS App_Nulls,
SUM(Customer_ID IS NULL) AS Customer_Nulls,
SUM(Age_Group IS NULL) AS Age_Nulls,
SUM(Gender IS NULL) AS Gender_Nulls,
SUM(State IS NULL) AS State_Nulls,
SUM(City IS NULL) AS City_Nulls,
SUM(Merchant_Name IS NULL) AS Merchant_Nulls,
SUM(Merchant_Category IS NULL) AS Category_Nulls,
SUM(Transaction_Type IS NULL) AS TransactionType_Nulls,
SUM(Payment_Mode IS NULL) AS PaymentMode_Nulls,
SUM(Bank_Name IS NULL) AS Bank_Nulls,
SUM(Amount_INR IS NULL) AS Amount_Nulls,
SUM(Cashback_INR IS NULL) AS Cashback_Nulls,
SUM(Transaction_Fee_INR IS NULL) AS Fee_Nulls,
SUM(Status IS NULL) AS Status_Nulls,
SUM(Failure_Reason IS NULL) AS FailureReason_Nulls,
SUM(Device_OS IS NULL) AS Device_Nulls,
SUM(Risk_Score IS NULL) AS Risk_Nulls,
SUM(Is_Suspected_Fraud IS NULL) AS Fraud_Nulls
FROM phonepe;
SELECT *
FROM phonepe
WHERE TRIM(State) = '';
SELECT * 
FROM phonepe 
WHERE TRIM(City) ='';
SELECT * 
FROM phonepe 
WHERE TRIM(Failure_Reason) ='';
SELECT COUNT(*) AS Blank_Failure_Reasons
FROM phonepe
WHERE Failure_Reason IS NULL
   OR TRIM(Failure_Reason) = '';
SELECT Status, COUNT(*) AS Total
FROM phonepe
WHERE Failure_Reason IS NULL
   OR TRIM(Failure_Reason) = ''
GROUP BY Status;
SELECT Failure_Reason from phonepe ; 
SELECT Status from phonepe ; 
SELECT *
FROM phonepe
WHERE Status = 'Failed'
AND (Failure_Reason IS NULL OR TRIM(Failure_Reason) = '');
SELECT *
FROM phonepe;
SELECT * 
FROM PHONEPE
WHERE Status = 'Success'
AND Failure_Reason IS NOT NULL
AND TRIM(Failure_Reason) <> '';
SELECT SUM(Amount_INR) as TotalRevenue from phonepe;
SELECT 
count(Transaction_ID) as TotalSales 
FROM phonepe;
SELECT
COUNT(DISTINCT Customer_ID) AS Unique_Customers
FROM phonepe;
SELECT
round(AVG(Amount_INR),2) AS Avg_Transaction
FROM phonepe;
SELECT
ROUND(SUM(Cashback_INR),2) AS Total_Cashback
FROM phonepe;
SELECT
ROUND(SUM(Transaction_Fee_INR),2) AS Total_Fee
FROM phonepe;

#Time Based Anaysis

SELECT
    Transaction_Date,
    Round(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY Transaction_Date
ORDER BY Transaction_Date;
SELECT
    Transaction_Date,
    COUNT(*) AS Total_Transactions
FROM phonepe
GROUP BY Transaction_Date
ORDER BY Transaction_Date;
SELECT
    DAYNAME(Transaction_Date) AS Day_Name,
    SUM(Amount_INR) AS Revenue
FROM phonepe
GROUP BY DAYNAME(Transaction_Date)
ORDER BY FIELD(
'Monday',
'Tuesday',
'Wednesday',
'Thursday',
'Friday',
'Saturday',
'Sunday'
);

# Customer Analysis

select Age_Group,
count(Transaction_ID) as Total_transactions
from phonepe
group by Age_Group
order by Total_transactions desc;
select Age_Group,
Round(sum(Amount_INR),2) as Total_Revenue
from phonepe
group by Age_Group
order by Total_Revenue desc;
select 
Gender,count(Transaction_ID) as Total_Transactions 
from phonepe
group by Gender;
select 
Gender,Round(Sum(Amount_INR),2) as Total_Revenue 
from phonepe
group by Gender;
select 
Customer_ID,Round(sum(Amount_INR),2) as Total_Spending
from phonepe
group by Customer_ID
order by Total_Spending DESC limit 10;
select 
Age_Group,Round(AVG(Amount_INR),2) as Revenue
from phonepe
group by Age_Group
order by Revenue desc;
Select 
state,Count(distinct Customer_ID) as unique_customer
from phonepe
group by state;

# merchant Analysis

SELECT
    Merchant_Name,
    ROUND(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY Merchant_Name
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    Merchant_Category,
    ROUND(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY Merchant_Category
ORDER BY Total_Revenue DESC;
SELECT
    Merchant_Category,
    count(Transaction_ID)as Total_transactions
FROM phonepe
GROUP BY Merchant_Category
ORDER BY Total_transactions DESC;
SELECT
    Merchant_Category,
    ROUND(AVG(Amount_INR),2) AS AVG_Revenue
FROM phonepe
GROUP BY Merchant_Category
ORDER BY AVG_Revenue DESC;
SELECT
    Merchant_Name,
    COUNT(*) AS Total_Transactions
FROM phonepe
GROUP BY Merchant_Name
ORDER BY Total_Transactions DESC
LIMIT 10;
SELECT
    Merchant_Category,
    ROUND(SUM(Cashback_INR),2) AS Total_Cashback
FROM phonepe
GROUP BY Merchant_Category
ORDER BY Total_Cashback DESC;
SELECT
    UPI_App,
    ROUND(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY UPI_App
ORDER BY Total_Revenue DESC;
SELECT
    UPI_App,
    COUNT(*) AS Total_Transactions
FROM phonepe
GROUP BY UPI_App
ORDER BY Total_Transactions DESC;
SELECT
    Bank_Name,
    ROUND(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY Bank_Name
ORDER BY Total_Revenue DESC;
SELECT
    Bank_Name,
    COUNT(*) AS Total_Transactions
FROM phonepe
GROUP BY Bank_Name
ORDER BY Total_Transactions DESC;
SELECT
    Payment_Mode,
    ROUND(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY Payment_Mode
ORDER BY Total_Revenue DESC;
SELECT
    UPI_App,
    COUNT(*) AS Total_Transactions,
    SUM(Status='Success') AS Successful_Transactions,
    ROUND(
        SUM(Status='Success') * 100.0 / COUNT(*),
        2
    ) AS Success_Rate
FROM phonepe
GROUP BY UPI_App
ORDER BY Success_Rate DESC;
SELECT
    Bank_Name,
    COUNT(*) AS Total_Transactions,
    SUM(Status='Success') AS Successful_Transactions,
    ROUND(
        SUM(Status='Success') * 100.0 / COUNT(*),
        2
    ) AS Success_Rate
FROM phonepe
GROUP BY Bank_Name
ORDER BY Success_Rate DESC;

# city and State Anlayis
SELECT
    State,
    ROUND(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY State
ORDER BY Total_Revenue DESC;
SELECT
    City,
    ROUND(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY City
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    State,
    COUNT(*) AS Total_Transactions
FROM phonepe
GROUP BY State
ORDER BY Total_Transactions DESC;
SELECT
    City,
    COUNT(*) AS Total_Transactions
FROM phonepe
GROUP BY City
ORDER BY Total_Transactions DESC
LIMIT 10;
SELECT
    State,
    ROUND(AVG(Amount_INR),2) AS Avg_Transaction
FROM phonepe
GROUP BY State
ORDER BY Avg_Transaction DESC;
SELECT
    State,
    UPI_App,
    ROUND(SUM(Amount_INR),2) AS Total_Revenue
FROM phonepe
GROUP BY State, UPI_App
ORDER BY State, Total_Revenue DESC;
WITH category_revenue AS
(
    SELECT
        State,
        Merchant_Category,
        SUM(Amount_INR) AS Revenue
    FROM phonepe
    GROUP BY State, Merchant_Category
),
ranking AS
(
    SELECT *,
           DENSE_RANK() OVER
           (
               PARTITION BY State
               ORDER BY Revenue DESC
           ) AS rk
    FROM category_revenue
)
SELECT
    State,
    Merchant_Category,
    Revenue
FROM ranking
WHERE rk = 1;
SELECT
    State,
    COUNT(DISTINCT Customer_ID) AS Unique_Customers
FROM phonepe
GROUP BY State
ORDER BY Unique_Customers DESC;

# Fraud Anlaysis

SELECT
    Is_Suspected_Fraud,
    COUNT(*) AS Total_Transactions
FROM phonepe
GROUP BY Is_Suspected_Fraud;

SELECT
    ROUND(
        SUM(Is_Suspected_Fraud = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Fraud_Percentage
FROM phonepe;
SELECT
    State,
    COUNT(*) AS Fraud_Transactions
FROM phonepe
WHERE Is_Suspected_Fraud = 'Yes'
GROUP BY State
ORDER BY Fraud_Transactions DESC;
SELECT
    UPI_App,
    COUNT(*) AS Fraud_Transactions
FROM phonepe
WHERE Is_Suspected_Fraud = 'Yes'
GROUP BY UPI_App
ORDER BY Fraud_Transactions DESC;
SELECT
    Bank_Name,
    COUNT(*) AS Fraud_Transactions
FROM phonepe
WHERE Is_Suspected_Fraud = 'Yes'
GROUP BY Bank_Name
ORDER BY Fraud_Transactions DESC;
SELECT
    Transaction_ID,
    Customer_ID,
    Amount_INR,
    Risk_Score
FROM phonepe
WHERE Risk_Score >= 80
ORDER BY Risk_Score DESC;
SELECT
    State,
    ROUND(AVG(Risk_Score),2) AS Avg_Risk_Score
FROM phonepe
GROUP BY State
ORDER BY Avg_Risk_Score DESC;
SELECT
    Failure_Reason,
    COUNT(*) AS Total
FROM phonepe
WHERE Status='Failed'
GROUP BY Failure_Reason
ORDER BY Total DESC;
SELECT
    Status,
    COUNT(*) AS Total_Transactions
FROM phonepe
GROUP BY Status;
SELECT
    ROUND(
        SUM(Status='Success')*100.0/COUNT(*),
        2
    ) AS Success_Rate
FROM phonepe;