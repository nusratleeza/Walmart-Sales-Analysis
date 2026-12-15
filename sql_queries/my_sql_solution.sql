--DROP TABLE IF EXISTS walmart;
SELECT *
FROM walmart
LIMIT 3;
--1. Analyze Payment Methods and Sales
-- ● Question: What are the different payment methods, and how many transactions and
-- items were sold with each method?
SELECT 
	payment_method,
	count(payment_method) as transections,
	SUM(quantity) AS items_sold_each_payment_method
FROM walmart
GROUP BY payment_method
ORDER BY 2 DESC;
-- ● Purpose: This helps understand customer preferences for payment methods, aiding in
-- payment optimization strategies.
-- 2. Identify the Highest-Rated Category in Each Branch
-- ● Question: Which category received the highest average rating in each branch?
SELECT 
	branch,
	category,
	AVG_RATING,
	RANK_
FROM(
	SELECT
		branch,
		category,
		ROUND(AVG(rating::"numeric"),2) as AVG_RATING,
		RANK() OVER(PARTITION BY branch ORDER BY AVG(rating::"numeric") DESC ) AS RANK_
	from walmart
	GROUP BY branch,category
	) as t1
WHERE t1.RANK_ =1;

SELECT
	branch,
	count(branch) as toal_b
FROM walmart
GROUP BY branch
ORDER BY 1;
-- ● Purpose: This allows Walmart to recognize and promote popular categories in specific
-- branches, enhancing customer satisfaction and branch-specific marketing.
-- 3. Determine the Busiest Day for Each Branch
-- ● Question: What is the busiest day of the week for each branch based on transaction
-- volume?
WITH
DayCounts AS
	(SELECT
		branch,
		TO_CHAR(TO_DATE(date,'DD/MM/YY'),'Day') as weak_day,
		COUNT(*) AS total_sales
	FROM walmart
	GROUP BY branch,weak_day
	),
RankedDays AS(
	SELECT 
		branch,
		weak_day,
		total_sales,
		RANK() OVER(
            PARTITION BY branch
            ORDER BY total_sales DESC
        ) AS busy_day_rank
		from DayCounts
)
select 
	branch,
    weak_day,
    total_sales
from RankedDays
WHERE busy_day_rank = 1; 
	
-- ● Purpose: This insight helps in optimizing staffing and inventory management to
-- accommodate peak days.
-- 4. Calculate Total Quantity Sold by Payment Method
-- ● Question: How many items were sold through each payment method?
SELECT
	payment_method,
	SUM(quantity) as each_type_seals
from walmart
GROUP BY 1;
-- ● Purpose: This helps Walmart track sales volume by payment type, providing insights
-- into customer purchasing habits.
-- 5. Analyze Category Ratings by City
-- ● Question: What are the average, minimum, and maximum ratings for each category in
-- each city?
SELECT
 city,
 category,
 ROUND(AVG(rating::numeric),2) as avg_rating,
 MAX(rating) AS maximum_rating,
 MIN(rating) as minimum_rating
from walmart
GROUP BY city,category
ORDER BY city ASC,avg_rating ASC;
-- ● Purpose: This data can guide city-level promotions, allowing Walmart to address
-- regional preferences and improve customer experiences.
-- 6. Calculate Total Profit by Category
-- ● Question: What is the total profit for each category, ranked from highest to lowest?
SELECT
	category,
	SUM(total_sales) as total_seals_each_category,
	SUM(revenue) as total_revenue_each_category
FROM
	(SELECT
		category,
		ROUND(total::"numeric",2) AS total_sales,
		ROUND((total::"numeric"*profit_margin::"numeric"),2) as revenue
	from walmart)
GROUP BY category
ORDER BY total_revenue_each_category DESC;
-- ● Purpose: Identifying high-profit categories helps focus efforts on expanding these
-- products or managing pricing strategies effectively.
-- 7. Determine the Most Common Payment Method per Branch
-- ● Question: What is the most frequently used payment method in each branch?
with
common_payment_table AS
(SELECT
	branch,
	payment_method,
	count(payment_method) as number_of_payment_method,
	RANK() OVER(
				PARTITION BY branch 
				ORDER BY count(payment_method) DESC
				) AS most_common_payment_method
FROM walmart
GROUP BY branch,payment_method)
SELECT
	branch,
	payment_method,
	number_of_payment_method
FROM common_payment_table
WHERE most_common_payment_method = 1
ORDER BY number_of_payment_method DESC;
--to verify is my RETURN true or i mistake in my queary i cross check with the highest rank 
SELECT *
from walmart
where branch = 'WALM058'
	AND 
	payment_method= 'Credit card';
-- ● Purpose: This information aids in understanding branch-specific payment preferences,
-- potentially allowing branches to streamline their payment processing systems.
-- 8. Analyze Sales Shifts Throughout the Day
-- ● Question: How many transactions occur in each shift (Morning, Afternoon, Evening)
-- across branches?
SELECT
 branch,
 time_sheft,
 count(invoice_id) as transactions
FROM(SELECT
	branch,
	invoice_id,
	CASE
		WHEN extract(HOUR FROM time::time) >= 6 AND extract(HOUR FROM time::time) <12 THEN 'Mornig'
		WHEN extract(HOUR FROM time::time) >= 12 AND extract(HOUR FROM time::time) <18 THEN 'Afternoon'
		WHEN extract(HOUR FROM time::time) >= 18 AND extract(HOUR FROM time::time) <=22 THEN 'Evening'
		ELSE 'Night'
	END AS time_sheft
	FROM walmart)
GROUP BY branch,time_sheft
order by branch ASC,transactions DESC;
-- ● Purpose: This insight helps in managing staff shifts and stock replenishment schedules,
-- especially during high-sales periods.
-- 9. Identify Branches with Highest Revenue Decline Year-Over-Year
-- ● Question: Which branches experienced the largest decrease in revenue compared to
-- the previous year?
WITH
Re_year AS
(SELECT 
	branch,
	year,
	SUM(revenue) as total_revenue_each_year
FROM(SELECT 
	branch,
 	total,
 	EXTRACT(YEAR FROM TO_DATE(date,'DD/MM/YY')) as year,
 	(total*profit_margin) as revenue
	FROM walmart)
GROUP bY branch,year
ORDER BY branch, year),
with_current_pre AS
(SELECT
	branch,
	year,
	total_revenue_each_year as current_year_R,
	LAG(total_revenue_each_year)
		OVER(
			PArtition BY branch	ORDER BY year		
		) AS previous_yerar_R
FROM Re_year)
SELECT 
	branch,
	year,
	ROUND(current_year_R::"numeric",2) AS current_year_R,
	ROUND(previous_yerar_R::"numeric",2) AS previous_yerar_R,
	ROUND((current_year_R::"numeric"-previous_yerar_R::"numeric"),2)AS Revenue_change
FROM with_current_pre
WHERE previous_yerar_R IS NOT NULL
ORDER BY branch, Revenue_change;  
-- ● Purpose: Detecting branches with declining revenue is crucial for understanding
-- possible local issues and creating strategies to boost sales or mitigate losses.
