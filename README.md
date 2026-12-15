# Walmart Sales Analysis using Python & SQL (PostgreSQL)

A complete data analytics project where I performed data extraction, preprocessing, cleaning, loading into PostgreSQL, and executed real-world business SQL queries to analyze Walmart sales across different branches, cities, and categories.

This project demonstrates an end-to-end data workflow — from raw dataset → cleaned dataset → PostgreSQL → insights using SQL ->interactive Dashboard using Power Bi and Tableau.

---
## Project Overview
- This project focuses on analyzing Walmart sales to answer business-driven questions such as:

- Which payment methods do customers prefer?

- What are the highest-rated product categories?

- What is the busiest day for each branch?

- Which city performs best?

- What categories generate the highest profit?

- Which branches have declining YoY revenue?

- The goal is to showcase data engineering + SQL analytics + business intelligence in one project.
---
## Tech Stack
| Layer                        | Technology                   |
| ---------------------------- | ---------------------------- |
| **Programming**              | Python (Pandas, Psycopg2)    |
| **Database**                 | PostgreSQL                   |
| **Tools**                    | Jupyter Notebook, VS Code    |
| **Dashboard**                | Power BI, Tableau            |   
| **Dataset Source**           | Kaggle Walmart Sales Dataset |

![alt text](screen_shot/deashboard-1.png)

![python](screen_shot/image.png)
## Project Structure
```bash
📁 walmart-sales-analysis
│── 📄 README.md
│── 📁 data
│     └── walmart_raw.csv
│── 📁 Power Bi
│     └── walmart deashboard.pbix
│── 📁 python
│     └── project.ipynb
│     └── Requirement.txt
│── 📁 sql_queries
│     └── my_sql_solution.sql
│     └── Business_problem.txt
│── 📁 screen_shot
```
---
## Python: Data Extraction, Preprocessing & Loading
You wrote a Python file that handles:

✔ 1. Load Raw Dataset

Reading from CSV and inspecting missing values, duplicates, formatting issues.

✔ 2. Data Preprocessing

- Standardizing column names

- Handling missing values

- Fixing inconsistent date formats (DD/MM/YY)

- Converting rating, price, quantity columns to numeric

- Correcting city/branch/category spelling

- Creating derived metrics such as:

    - profit_margin

    - revenue

    - total_sales

    - time_shift (Morning/Afternoon/Evening/Night)

✔ 3. Loading into PostgreSQL

Using Psycopg2:

- Creating walmart table

- Inserting cleaned records

- Running basic verification queries

This ensures the SQL analysis executes on clean, reliable data.
## SQL Analysis — Business Questions Answered

Your SQL file contains high-value analytical queries. Below is a summary for the README:
---
1️⃣ Analyze Payment Methods and Sales

Identify most used payment methods & quantity sold through each.

✔ Helps in understanding customer payment preferences.
---
2️⃣ Highest Rated Category per Branch

Using RANK() window function to find the best-rated product category in every branch.

✔ Useful for branch-wise product promotion.
---
3️⃣ Busiest Day of the Week

Extract day from date and use ranking to find busiest weekday.

✔ Supports staff scheduling & inventory planning.
---
4️⃣ Items Sold by Payment Method

Simple aggregation to see which payment type contributes most to sales volume.

✔ Helps optimize payment processing systems.
---
5️⃣ Category Ratings by City

Average, min, and max rating for each category grouped by city.

✔ Reveals regional customer preferences.
---
6️⃣ Total Profit by Category

Compute:
```
revenue = total * profit_margin
```
Then aggregate per category.

✔ Highlights most profitable categories.
---
7️⃣ Most Common Payment Method per Branch

Using RANK() on count of payment methods per branch.
---
✔ Helps branches streamline checkout flow.
---
8️⃣ Sales Shifts (Morning/Afternoon/Evening)

Extract hour from timestamp and classify into time slots.

✔ Supports shift planning & operational optimization.
---
9️⃣ Revenue Decline Year-over-Year

Calculate YOY change using:

- LAG()

- Year extraction

- Window functions

✔ Highlights branches with declining performance.
![sql](screen_shot/image1.png)
## How to Run the Project
1. Clone the repo
```bash
git clone https://github.com/abidsarkar/walmart-sales-analysis-python-sql.git
```
2. Install dependencies
```bash
pip install -r requirements.txt
```
3. Create PostgreSQL database
```sql
CREATE DATABASE walmart;
```
## Dataset Source
[Dataset](https://www.kaggle.com/datasets/najir0123/walmart-10k-sales-datasets/code)
![alt text](screen_shot/deshboard-2.png)
# tableau
![alt text](<tableau/simple dashboard.png>)