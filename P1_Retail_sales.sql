CREATE TABLE retail_sales(
                          transactions_id INT PRIMARY KEY,	             
						  sale_date DATE,
						  sale_time TIME,
						  customer_id INT,
						  gender VARCHAR(7),
						  age INT,
						  category VARCHAR(15),
						  quantiy INT,
						  price_per_unit FLOAT,
						  cogs FLOAT,
						  total_sale FLOAT
               
);
SELECT COUNT(*) FROM retail_sales;

------------- DATA CLEANING-------------------

SELECT * FROM retail_sales
WHERE 
transactions_id IS NULL
OR
sale_date IS NULL
OR
sale_time IS NULL
OR
customer_id IS NULL
OR
gender IS NULL
OR
age IS NULL
OR
category IS NULL
OR
quantiy IS NULL
OR
price_per_unit IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL;
------------------------------
DELETE FROM retail_sales
WHERE 
transactions_id IS NULL
OR
sale_date IS NULL
OR
sale_time IS NULL
OR
customer_id IS NULL
OR
gender IS NULL
OR
age IS NULL
OR
category IS NULL
OR
quantiy IS NULL
OR
price_per_unit IS NULL
OR
cogs IS NULL
OR
total_sale IS NULL;

-----------------DATA EXPLORATION-----------------------

-- HOW MANY SALES WE HAVE?
SELECT COUNT(*) AS total_sales FROM retail_sales

-- HOW MANY CUSTOMERS WE HAVE?
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM retail_sales

------------------DATA ANALYSIS & BUSINESS PROBLEMS-----------------------
--1.RETRIEVE ALL COLUMNS FOR SALES MADE ON '2022-11-05'

SELECT * 
FROM retail_sales
WHERE sale_date = '2022-11-05'

--2.RETRIEVE ALL TRANSACTIONS WHERE THE CATEGORY IS 'CLOTHING' AND THE QUANTITY SOLD IS MORE THAN 4 IN THE MONTH OF NOV-2022

SELECT *
FROM retail_sales
WHERE 
     category ='Clothing'
     AND 
	 TO_CHAR(sale_date,'YYYY-MM') = '2022-11'
     AND
	 quantiy >= 4 

--3.CALCULATE THE TOTAL SALES(total_sale) FOR EACH CATEGORY.

SELECT 
category,
SUM(total_sale) AS net_sales,
COUNT(*) AS total_orders
FROM retail_sales
GROUP BY 1

--4.FIND THE AVG AGE OF CUSTOMERS WHO PURCHASED ITEMS FROM THE 'beaty' CATEGEORY.

SELECT 
ROUND(AVG(age),2) AS avg_age
FROM retail_sales
WHERE category = 'Beauty'

--5.FIND ALL TRANSACTIONS WHERE THE total_sales IS GREATET THAN 1000.

SELECT *
FROM retail_sales
WHERE total_sale >= 1000

--6.FIND THE TOTAL NUMBER OF TRANSACTIONS(transaction_id) MADE BY EACH GENDER IN EACH CATEGORY.

SELECT
      category,
      gender,
      COUNT(*) AS total_trans
FROM retail_sales
GROUP BY 
       category,
       gender
ORDER BY 1

--7. CALCULATE THE AVG SALE OF THE MONTH.FIND OUT BEST SELLING MONTH IN EACH YEAR

SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
	EXTRACT(MONTH FROM sale_date) as month,
	AVG(total_sale)
FROM retail_sales
GROUP BY 1,2
ORDER BY 1,3 DESC

--8. FIND THE TOP 5 CUSTOMERS BASED ON THE HIGHEST TOTAL SALES.

SELECT
      customer_id,
	  Sum(total_sale)
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5

--9.FIND THE NUMBER OF UNIQUE CUSTOMERS WHO PURCHASED ITEMS FROM EACH CATEGORY.

SELECT
      category,
      COUNT(DISTINCT customer_id)
FROM retail_sales
GROUP BY 1

--10.TO CREATE EACH SHIFT AND NUMBER OF ORDERES (EX morning <=12  afternoon btw 12&17  evening > 17)

WITH hourly_sale
as
(
SELECT *,

       CASE
	       WHEN EXTRACT(HOUR FROM sale_time) < 12  THEN 'Morning'
		   WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17  THEN 'Afternoon'
		   ELSE 'Evening'
	   END AS shift
      
FROM retail_sales
)
SELECT 
      shift,
      COUNT(*) FROM hourly_sale
      GROUP BY 1













