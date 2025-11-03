CREATE DATABASE IF NOT EXISTS db_churn;

Select* from db_churn.customer_data;

Select Gender, COUNT(Gender) as Total, 
(COUNT(Gender)/ (SELECT COUNT(*) FROM db_churn.customer_data))*100 as percentage
FROM db_churn.customer_data
GROUP BY Gender;

Select Contract, COUNT(Contract) as Total_Contract, 
(COUNT(Contract)/ (SELECT COUNT(*) FROM db_churn.customer_data))*100 as percentage_Contract
FROM db_churn.customer_data
GROUP BY Contract;

Select State, COUNT(State) as Total_State, 
(COUNT(State)/ (SELECT COUNT(*) FROM db_churn.customer_data))*100 as percentage_State
FROM db_churn.customer_data
GROUP BY State;

Select Customer_Status, COUNT(Customer_Status) as Total_Customer_Status, 
(COUNT(Customer_Status)/ (SELECT COUNT(*) FROM db_churn.customer_data))*100 as percentage_Customer_Status
FROM db_churn.customer_data
GROUP BY Customer_Status;

SELECT DISTINCT Internet_Type
FROM db_churn.customer_data
