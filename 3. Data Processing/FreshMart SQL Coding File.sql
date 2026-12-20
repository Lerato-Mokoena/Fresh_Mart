-- Databricks notebook source
--Checking the rows and columns of the dataset
SELECT *
FROM marts.fresh.transactions
LIMIT 100;

--Counting how big the dataset is
SELECT COUNT (*)
FROM marts.fresh.transactions;

--Time period: What is period of this data?
SELECT MIN(transaction_date) AS start_date,
       MAX(transaction_date) AS end_date
FROM marts.fresh.transactions;

---Checking the number of unique transaction IDS
SELECT COUNT (DISTINCT transaction_id)
FROM marts.fresh.transactions;

SELECT COUNT(transaction_id) AS total_transactions
FROM marts.fresh.transactions;

----Store ID-----
--Number 0f unique store ids
SELECT COUNT (DISTINCT store_id)
FROM marts.fresh.transactions;

--Checking the number of unique stores
SELECT COUNT (DISTINCT store_id)
FROM marts.fresh.transactions;

--Customers
---Number of row that do not have nulls 
SELECT COUNT (customer_id) AS None_nulls
FROM marts.fresh.transactions;

---Number of row that do not have nulls 
SELECT COUNT (customer_id) AS None_nulls
FROM marts.fresh.transactions;

SELECT COUNT (*)
FROM marts.fresh.transactions
WHERE `customer_id` IS NOT NULL;

--Number of rows with no NULL values
SELECT COUNT (*)
FROM marts.fresh.transactions
WHERE `customer_id` IS NULL;

--Day of week: different day names
SELECT DISTINCT
    day_of_week
FROM marts.fresh.transactions
ORDER BY day_of_week;

---Payment method
---Counting how many people are using each payment method and are not NULL in the customer ID column
SELECT payment_method,
       COUNT (customer_id)
FROM marts.fresh.transactions
GROUP BY payment_method;

---Counting how many people are using each payment method 
SELECT payment_method,
       COUNT (*)
FROM marts.fresh.transactions
GROUP BY payment_method;

SELECT COUNT (*)
FROM marts.fresh.transactions
WHERE payment_method ='Card';

SELECT COUNT (*)
FROM marts.fresh.transactions
WHERE payment_method ='Cash';

SELECT COUNT (*)
FROM marts.fresh.transactions
WHERE payment_method ='Mobile';

--Loyatly memebers
SELECT COUNT (*)
FROM marts.fresh.transactions
WHERE 'NO' = is_loyalty_member;

---Checking if we have NULLS on our table
SELECT *
FROM marts.fresh.transactions
WHERE store_id IS NULL AND transaction_date IS NULL;

---Checking if we have NULLS on our table
SELECT *
FROM marts.fresh.transactions
WHERE IN (transaction_id, store_id, transaction_date,day_of_week, customer_id) IS NULL;

---Revenue
SELECT
    ROUND(SUM(basket_value_zar), 2) AS Total_Revenue,
    ROUND(AVG(basket_value_zar), 2) AS Average_Revenue
FROM marts.fresh.transactions;

---Finding the average of the basket size in ZAR
SELECT ROUND(AVG (basket_value_zar),2) AS Avg_basket_size_ZAR,
       ROUND(AVG (num_items),2) AS Avg_basket_size_items
FROM marts.fresh.transactions;



---Lowest amount a customer spent in a transaction and highest amount a customer spent in a transaction
SELECT
       MIN(basket_value_zar) AS Min_value,
       MAX(basket_value_zar) AS Max_value
FROM marts.fresh.transactions;

--Items
---Checking the number of items available
SELECT COUNT(num_items)
FROM marts.fresh.transactions;

--Calculating the total number of items across all transactions.
SELECT
SUM(num_items) AS number_of_items
FROM marts.fresh.transactions;

--calculating the average number of items per transaction
SELECT
AVG(num_items) AS avg_of_items
FROM marts.fresh.transactions;

SELECT *
FROM marts.fresh.transactions
LIMIT 100;

----CASE STATEMENTS----
--Basket items
SELECT num_items,
CASE
    WHEN num_items BETWEEN 1 AND 5 THEN 'Small Basket'
    WHEN num_items BETWEEN 6 AND 10 THEN 'Medium Basket'
    WHEN num_items BETWEEN 11 AND 20 THEN 'Large Basket'
    WHEN num_items BETWEEN 21 AND 30 THEN 'Very Large Basket'
    WHEN num_items BETWEEN 31 AND 42 THEN 'Extremely Large Basket'
    ELSE 'Unknown'
END AS Item_Category
FROM marts.fresh.transactions; 

--Basket value category
SELECT 
    basket_value_zar,
       CASE
            WHEN basket_value_zar BETWEEN 10.55 AND 99.99 THEN 'Low Spending'
            WHEN basket_value_zar BETWEEN 100 AND 199.99 THEN 'Budget Spending'
            WHEN basket_value_zar BETWEEN 200 AND 299.99 THEN 'Moderate Spending'
            WHEN basket_value_zar BETWEEN 300 AND 499.99 THEN 'Mid-Range Spending'
            WHEN basket_value_zar BETWEEN 500 AND 699.99 THEN 'High Spending'
            WHEN basket_value_zar BETWEEN 700 AND 899.99 THEN 'Very High Spending'
            WHEN basket_value_zar BETWEEN 900 AND 1093.34 THEN 'Highest Spending'
    ELSE 'Outside Range'
END AS Spending_Category
FROM marts.fresh.transactions;

---Using a case statement to replace Nulls in the customer 
SELECT 
    CASE 
        WHEN customer_id IS NULL THEN 'Not Loyalty Member'
        ELSE customer_id
        END AS Customer_loyatly_memeber
FROM marts.fresh.transactions;

SELECT
     CASE
          WHEN customer_id IS NULL THEN 'No customer id'
          ELSE customer_id
           END AS customer_id_status
FROM marts.fresh.transactions; 

SELECT
    CASE
        WHEN transaction_date BETWEEN DATE '2025-01-01' AND DATE '2025-03-31' THEN 'First quarter'
        WHEN transaction_date BETWEEN DATE '2025-04-01' AND DATE '2025-06-30' THEN 'Second quarter'
        WHEN transaction_date BETWEEN DATE '2025-07-01' AND DATE '2025-09-30' THEN 'Third quarter'
        WHEN transaction_date BETWEEN DATE '2025-10-01' AND DATE '2025-12-31' THEN 'Last quarter'
        ELSE 'No quarter'
    END AS yearly_quarter
FROM marts.fresh.transactions;

---Number of transactions in each quarter
SELECT
    CASE
        WHEN transaction_date BETWEEN DATE '2025-01-01' AND DATE '2025-03-31' THEN 'First quarter'
        WHEN transaction_date BETWEEN DATE '2025-04-01' AND DATE '2025-06-30' THEN 'Second quarter'
        WHEN transaction_date BETWEEN DATE '2025-07-01' AND DATE '2025-09-30' THEN 'Third quarter'
        WHEN transaction_date BETWEEN DATE '2025-10-01' AND DATE '2025-12-31' THEN 'Last quarter'
        ELSE 'No quarter'
    END AS yearly_quarter,
    COUNT(*) AS total_transactions
FROM marts.fresh.transactions
GROUP BY yearly_quarter
ORDER BY yearly_quarter;


---Payment method
SELECT
    payment_method,
    CASE
        WHEN payment_method = 'Card' THEN 'Card Payment'
        WHEN payment_method = 'Cash' THEN 'Cash Payment'
        WHEN payment_method = 'Mobile' THEN 'Mobile Payment'
        ELSE 'Other Payment'
    END AS Payment_Category
FROM marts.fresh.transactions;

SELECT
  day_of_week,
      CASE
        WHEN day_of_week IN ('Saturday', 'Sunday') THEN 'Weekend'
        WHEN day_of_week IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday') THEN 'Weekday'
        ELSE 'Unknown'
END AS Day_Category
FROM marts.fresh.transactions; 

---calculates the average number of items purchased and the average amount spent per transaction
SELECT
    CASE
         WHEN basket_value_zar BETWEEN 10.55 AND 99.99 THEN 'Low Spending'
            WHEN basket_value_zar BETWEEN 100 AND 199.99 THEN 'Budget Spending'
            WHEN basket_value_zar BETWEEN 200 AND 299.99 THEN 'Moderate Spending'
            WHEN basket_value_zar BETWEEN 300 AND 499.99 THEN 'Mid-Range Spending'
            WHEN basket_value_zar BETWEEN 500 AND 699.99 THEN 'High Spending'
            WHEN basket_value_zar BETWEEN 700 AND 899.99 THEN 'Very High Spending'
            WHEN basket_value_zar BETWEEN 900 AND 1093.34 THEN 'Highest Spending'
    ELSE 'Outside Range'
    END AS Spending_category,
    ROUND(AVG(num_items),2) AS Avg_items,
    ROUND(AVG(basket_value_zar),2) AS Avg_price
FROM marts.fresh.transactions
GROUP BY Spending_category
ORDER BY Avg_price DESC;

---Spending pattern of loyalty memebers and non loyalty memeber
SELECT
    num_items,
    basket_value_zar,
    is_loyalty_member,
    CASE
            WHEN basket_value_zar BETWEEN 10.55 AND 99.99 THEN 'Low Spending'
            WHEN basket_value_zar BETWEEN 100 AND 199.99 THEN 'Budget Spending'
            WHEN basket_value_zar BETWEEN 200 AND 299.99 THEN 'Moderate Spending'
            WHEN basket_value_zar BETWEEN 300 AND 499.99 THEN 'Mid-Range Spending'
            WHEN basket_value_zar BETWEEN 500 AND 699.99 THEN 'High Spending'
            WHEN basket_value_zar BETWEEN 700 AND 899.99 THEN 'Very High Spending'
            WHEN basket_value_zar BETWEEN 900 AND 1093.34 THEN 'Highest Spending'
    ELSE 'Outside Range'
    END AS Spending_category
FROM marts.fresh.transactions
ORDER BY basket_value_zar DESC;

----
SELECT
    num_items,
    basket_value_zar,
    payment_method,
    CASE
        WHEN basket_value_zar < 100 THEN 'Budget'
        WHEN basket_value_zar < 200 THEN 'Low'
        WHEN basket_value_zar < 300 THEN 'Moderate'
        WHEN basket_value_zar < 500 THEN 'Mid-range'
        WHEN basket_value_zar < 700 THEN 'High'
        WHEN basket_value_zar < 1000 THEN 'Very High'
        ELSE 'Extremely High'
    END AS Spending_category
FROM marts.fresh.transactions
ORDER BY basket_value_zar DESC;  

------------------------------Stores------------------------------------------------------
--Inspecting the dataset
SELECT *
FROM marts.fresh.stores;

--Counting the number of store ids
SELECT COUNT(store_id)
FROM marts.fresh.stores;

--Unique store id
SELECT COUNT(DISTINCT store_id)
FROM marts.fresh.stores;
--
---Year which the first store and last store was opened
SELECT
MIN(opened_year) AS started_year, 
MAX(opened_year) AS last_year
FROM marts.fresh.stores; 

---Store name
--Counting the number of stores
SELECT COUNT(*)
    store_name
FROM marts.fresh.stores; 

--Counting the number of provinces
SELECT COUNT(*)
    province
FROM marts.fresh.stores; 

--Unique number of stores
SELECT COUNT (DISTINCT province)
FROM marts.fresh.stores; 

--Number of region managers
SELECT COUNT(*)
   region_manager
FROM marts.fresh.stores; 

SELECT COUNT (DISTINCT region_manager)
FROM marts.fresh.stores; 

--Store format
---Counting the number of store formats
SELECT COUNT(store_format)
FROM marts.fresh.stores; 

--Unique store formats 
SELECT COUNT(DISTINCT store_format)
FROM marts.fresh.stores; 

---Competitors
--NULL Values
SELECT *
FROM marts.fresh.stores
WHERE competitor_open_date IS NULL;

--No NULL Values
SELECT *
FROM marts.fresh.stores
WHERE competitor_open_date IS NOT NULL;

--Number of competitors
SELECT COUNT (*)
FROM marts.fresh.stores
WHERE has_nearby_competitor = 'Yes';

SELECT COUNT (*)
FROM marts.fresh.stores
WHERE has_nearby_competitor = 'No';

SELECT COUNT(*)
FROM marts.fresh.stores
WHERE competitor_open_date IS NULL; 

SELECT COUNT(*)
FROM marts.fresh.stores
WHERE competitor_open_date IS NOT NULL; 

--Number of floor areas
SELECT COUNT(floor_area_sqm)
FROM marts.fresh.stores; 

SELECT
    MIN(floor_area_sqm) AS Smallest_Store,
    MAX(floor_area_sqm) AS Largest_Store
FROM marts.fresh.stores;

SELECT
    store_format,
    COUNT(*) AS Total_Stores
FROM marts.fresh.stores
GROUP BY store_format
ORDER BY Total_Stores DESC;

SELECT
    province,
    store_format
FROM marts.fresh.stores
ORDER BY province, store_format;

------CASE STATEMENTS-----
SELECT *
FROM marts.fresh.stores;

SELECT
    floor_area_sqm,
    CASE
        WHEN floor_area_sqm < 500 THEN 'Very Small'
        WHEN floor_area_sqm < 1000 THEN 'Small'
        WHEN floor_area_sqm < 1500 THEN 'Medium'
        WHEN floor_area_sqm < 2000 THEN 'Large'
        WHEN floor_area_sqm < 3000 THEN 'Very Large'
        ELSE 'Extra Large'
    END AS Store_Size
FROM marts.fresh.stores
ORDER BY floor_area_sqm ASC;

SELECT
    region_manager,
    CASE
        WHEN region_manager IN ('T. Molefe', 'R. Petersen', 'P. van Wyk')
            THEN 'Gauteng region managers'
        WHEN region_manager IN ('T. Molefe', 'K. Mahlangu')
            THEN 'Western Cape region managers'
        WHEN region_manager IN ('N. Dlamini', 'P. van Wyk', 'R. Petersen', 'S. Naidoo', 'K. Mahlangu')
            THEN 'KwaZulu-Natal region managers'
        ELSE 'Non region_manager'
    END AS Regional_Managers
FROM marts.fresh.stores;

SELECT
      has_nearby_competitor,
    CASE
          WHEN has_nearby_competitor = 'Yes' THEN 'Competitors'
          WHEN has_nearby_competitor = 'No' THEN 'No Competitors'
               ELSE 'Unknown'
    END AS Competitor_Status
FROM marts.fresh.stores;

SELECT
    competitor_open_date,
    CASE
        WHEN competitor_open_date IS NULL THEN 'No Competitor Opening Date'
        ELSE 'Competitor Opening Date Available'
    END AS Competitor_Date_Status
FROM marts.fresh.stores;

----------------------Stockouts----------------------------------------------------------
--Inspecting the dataset
SELECT *
FROM marts.fresh.stockouts; 

--Timeline of the dataset
SELECT
MIN(DATE(date)) AS start_date,
MAX(DATE(date)) AS end_date
FROM marts.fresh.stockouts; 

--Duration
SELECT
    MIN(duration_hours) AS Minimum_Duration,
    MAX(duration_hours) AS Maximum_Duration,
    ROUND(AVG(duration_hours), 2) AS Average_Duration
FROM marts.fresh.stockouts;

--Counting the number of store ids
SELECT COUNT(store_id)
FROM marts.fresh.stockouts;

--Unique store id
SELECT COUNT(DISTINCT store_id)
FROM marts.fresh.stockouts;

 --Counting the number of store ids
SELECT COUNT(store_id)
FROM marts.fresh.stores;

--Unique store id
SELECT COUNT(DISTINCT store_id)
FROM marts.fresh.stores;

--Cleaning unique cleaning products
SELECT
    COUNT(DISTINCT category) AS Unique_Categories
FROM marts.fresh.stockouts;
        




-----------CASE STATEMENTS----------------------------------



SELECT duration_hours,
CASE
    WHEN duration_hours = 5 THEN 'Opening Hour (05h00–05h59)'
    WHEN duration_hours = 6 THEN 'Early Trading Period (06h00–06h59)'
    WHEN duration_hours = 7 THEN 'Morning Trading Period (07h00–07h59)'
    WHEN duration_hours = 8 THEN 'Peak Period (08h00–08h59)'
    WHEN duration_hours = 9 THEN 'Final Trading Hour (09h00–09h59)'
    WHEN duration_hours = 10 THEN 'Store Closing Time (10h00)'
    ELSE 'Other'
END AS Trading_Period
FROM marts.fresh.stockouts
ORDER BY duration_hours ASC;

SELECT
     date,
        CASE
                    -- Month names

        CASE
            WHEN date BETWEEN DATE '2025-01-01' AND DATE '2025-01-31'
                THEN 'January'
            WHEN date BETWEEN DATE '2025-02-01' AND DATE '2025-02-28'
                THEN 'February'
            WHEN date BETWEEN DATE '2025-03-01' AND DATE '2025-03-31'
                THEN 'March'
            WHEN date BETWEEN DATE '2025-04-01' AND DATE '2025-04-30'
                THEN 'April'
            WHEN date BETWEEN DATE '2025-05-01' AND DATE '2025-05-31'
                THEN 'May'
            WHEN date BETWEEN DATE '2025-06-01' AND DATE '2025-06-30'
                THEN 'June'
            WHEN date BETWEEN DATE '2025-07-01' AND DATE '2025-07-31'
                THEN 'July'
            WHEN date BETWEEN DATE '2025-08-01' AND DATE '2025-08-31'
                THEN 'August'
            WHEN date BETWEEN DATE '2025-09-01' AND DATE '2025-09-30'
                THEN 'September'
            WHEN date BETWEEN DATE '2025-10-01' AND DATE '2025-10-31'
                THEN 'October'
            WHEN date BETWEEN DATE '2025-11-01' AND DATE '2025-11-30'
                THEN 'November'
            WHEN date BETWEEN DATE '2025-12-01' AND DATE '2025-12-31'
                THEN 'December'
            ELSE 'Unknown month'
        END AS month_name
     
FROM marts.fresh.stockouts;

------------------------------------------------------------------------------------------
--------------------------------------FINAL CODE------------------------------------------
--

------------------- FINAL  CODE ----------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------
-- NEW CODE
WITH CTE1 AS (

    SELECT DISTINCT
        transaction_id,
        store_id,
        transaction_date,
        day_of_week,
        customer_id,
        payment_method,
        is_loyalty_member,
        basket_value_zar,
        num_items,

        -- Item categories

        CASE
            WHEN num_items BETWEEN 1 AND 5 THEN 'Small basket'
            WHEN num_items BETWEEN 6 AND 10 THEN 'Medium basket'
            WHEN num_items BETWEEN 11 AND 20 THEN 'Large basket'
            WHEN num_items BETWEEN 21 AND 30 THEN 'Very large basket'
            WHEN num_items BETWEEN 31 AND 42 THEN 'Extremely large basket'
            ELSE 'Unknown'
        END AS item_category,

        -- Spending categories

        CASE
            WHEN basket_value_zar BETWEEN 10.55 AND 99.99 THEN 'Low spending'
            WHEN basket_value_zar BETWEEN 100 AND 199.99 THEN 'Budget spending'
            WHEN basket_value_zar BETWEEN 200 AND 299.99 THEN 'Moderate spending'
            WHEN basket_value_zar BETWEEN 300 AND 499.99 THEN 'Mid-range spending'
            WHEN basket_value_zar BETWEEN 500 AND 699.99 THEN 'High spending'
            WHEN basket_value_zar BETWEEN 700 AND 899.99 THEN 'Very high spending'
            WHEN basket_value_zar BETWEEN 900 AND 1093.34 THEN 'Highest spending'
            ELSE 'Outside Range'
        END AS spending_category,

        -- Customer ID status

        CASE
            WHEN customer_id IS NULL THEN 'No customer id'
            ELSE CAST(customer_id AS STRING)
        END AS customer_id_status,

        -- Transaction quarter

        CASE
            WHEN transaction_date BETWEEN DATE '2025-01-01' AND DATE '2025-03-31'
                THEN 'First quarter'
            WHEN transaction_date BETWEEN DATE '2025-04-01' AND DATE '2025-06-30'
                THEN 'Second quarter'
            WHEN transaction_date BETWEEN DATE '2025-07-01' AND DATE '2025-09-30'
                THEN 'Third quarter'
            WHEN transaction_date BETWEEN DATE '2025-10-01' AND DATE '2025-12-31'
                THEN 'Last quarter'
            ELSE 'No quarter'
        END AS yearly_quarter,

        -- Payment category

        CASE
            WHEN payment_method = 'Card' THEN 'Card payment'
            WHEN payment_method = 'Cash' THEN 'Cash payment'
            WHEN payment_method = 'Mobile' THEN 'Mobile payment'
            ELSE 'Other Payment'
        END AS payment_category,

        -- Weekend vs Weekday

        CASE
            WHEN day_of_week IN ('Saturday', 'Sunday') THEN 'Weekend'
            WHEN day_of_week IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday')
                THEN 'Weekday'
            ELSE 'Unknown'
        END AS day_category,

        -- Transaction month (January to December)

        CASE
            WHEN MONTH(transaction_date) = 1 THEN 'January'
            WHEN MONTH(transaction_date) = 2 THEN 'February'
            WHEN MONTH(transaction_date) = 3 THEN 'March'
            WHEN MONTH(transaction_date) = 4 THEN 'April'
            WHEN MONTH(transaction_date) = 5 THEN 'May'
            WHEN MONTH(transaction_date) = 6 THEN 'June'
            WHEN MONTH(transaction_date) = 7 THEN 'July'
            WHEN MONTH(transaction_date) = 8 THEN 'August'
            WHEN MONTH(transaction_date) = 9 THEN 'September'
            WHEN MONTH(transaction_date) = 10 THEN 'October'
            WHEN MONTH(transaction_date) = 11 THEN 'November'
            WHEN MONTH(transaction_date) = 12 THEN 'December'
            ELSE 'Unknown month'
        END AS transaction_month

    FROM marts.fresh.transactions
),

-------------------- STORES ------------------------

CTE2 AS (

    SELECT DISTINCT
        store_id,
        store_name,
        province,
        opened_year,
        store_format,
        floor_area_sqm,
        region_manager,
        has_nearby_competitor,
        competitor_open_date,

        -- Store size

        CASE
            WHEN floor_area_sqm < 500 THEN 'Very small'
            WHEN floor_area_sqm < 1000 THEN 'Small'
            WHEN floor_area_sqm < 1500 THEN 'Medium'
            WHEN floor_area_sqm < 2000 THEN 'Large'
            WHEN floor_area_sqm < 3000 THEN 'Very large'
            ELSE 'Extra large'
        END AS store_size,

        -- Province managers

        CASE
            WHEN region_manager IN ('T. Molefe', 'R. Petersen', 'P. van Wyk')
                THEN 'Gauteng region managers'
            WHEN region_manager IN ('T. Molefe', 'K. Mahlangu')
                THEN 'Western Cape region managers'
            WHEN region_manager IN ('N. Dlamini', 'P. van Wyk', 'R. Petersen',
                                    'S. Naidoo', 'K. Mahlangu')
                THEN 'KwaZulu-Natal region managers'
            ELSE 'Non region manager'
        END AS province_managers,

        -- Competitor status

        CASE
            WHEN has_nearby_competitor = 'Yes' THEN 'Competitors'
            WHEN has_nearby_competitor = 'No' THEN 'No competitors'
            ELSE 'Unknown'
        END AS competitor_status,

        -- Competitor opening date availability

        CASE
            WHEN competitor_open_date IS NULL THEN 'No date'
            ELSE 'Date available'
        END AS competitor_open_date_status

    FROM marts.fresh.stores
),

-------------------- STOCKOUTS ------------------------

CTE3 AS (

    SELECT 
        store_id,
        category,
        date,
        duration_hours,
        note,

        -- Trading periods

        CASE
            WHEN duration_hours = 5 THEN 'Opening hour (05h00–05h59)'
            WHEN duration_hours = 6 THEN 'Early trading period (06h00–06h59)'
            WHEN duration_hours = 7 THEN 'Morning trading period (07h00–07h59)'
            WHEN duration_hours = 8 THEN 'Peak period (08h00–08h59)'
            WHEN duration_hours = 9 THEN 'Final trading hour (09h00–09h59)'
            WHEN duration_hours = 10 THEN 'Store closing time (10h00)'
            ELSE 'Other'
        END AS trading_period,

        -- Stockout month

        CASE
            WHEN MONTH(date) = 1 THEN 'January'
            WHEN MONTH(date) = 2 THEN 'February'
            WHEN MONTH(date) = 3 THEN 'March'
            WHEN MONTH(date) = 4 THEN 'April'
            WHEN MONTH(date) = 5 THEN 'May'
            WHEN MONTH(date) = 6 THEN 'June'
            WHEN MONTH(date) = 7 THEN 'July'
            WHEN MONTH(date) = 8 THEN 'August'
            WHEN MONTH(date) = 9 THEN 'September'
            WHEN MONTH(date) = 10 THEN 'October'
            WHEN MONTH(date) = 11 THEN 'November'
            WHEN MONTH(date) = 12 THEN 'December'
            ELSE 'Unknown month'
        END AS month_name

    FROM marts.fresh.stockouts
)

-------------------- JOINING TABLES ------------------------

SELECT

    -- Transaction information

    A.transaction_id,
    A.store_id,
    A.customer_id_status,
    A.transaction_date,
    A.transaction_month,
    A.day_of_week,
    A.day_category,
    A.yearly_quarter,
    A.basket_value_zar,
    A.num_items,
    A.payment_category,
    A.is_loyalty_member,
    A.item_category,
    A.spending_category,

    -- Store information

    B.store_name,
    B.province,
    B.opened_year,
    B.store_format,
    B.floor_area_sqm,
    B.store_size,
    B.region_manager,
    B.province_managers,
    B.has_nearby_competitor,
    B.competitor_status,
    B.competitor_open_date,
    B.competitor_open_date_status,

    -- Stockout information

    C.category AS stockout_category,
    C.date AS stockout_date,
    C.month_name,
    C.duration_hours,
    C.trading_period,
    c.note

FROM CTE1 A

LEFT JOIN CTE2 B
    ON A.store_id = B.store_id

LEFT JOIN CTE3 C
    ON A.store_id = C.store_id;


----------------------------------------------------------------------------------------
                    -------END OF THE FINAL CODE-------
----------------------------------------------------------------------------------------
