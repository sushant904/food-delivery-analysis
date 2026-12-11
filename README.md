# Food Delivery Order Analysis

End-to-end analysis of **1,200 food delivery orders** (150 customers, 30 restaurants, 4 cities) using **Python, SQL, Excel and Power BI**.

## Tools
| Tool | Used for |
| --- | --- |
| Python (Pandas, NumPy, Matplotlib) | Data cleaning, merging, EDA, outlier detection, charts |
| MySQL | Business queries: joins, subqueries, CTEs, window functions |
| Excel | XLOOKUP, nested IF categories, COUNTIFS summaries, 6 pivot tables |
| Power BI | Interactive dashboard with KPI cards, charts and slicers |

## Project structure
```
data/      real_orders.csv, customers.csv, restaurants.csv (raw) and orders_cleaned.csv (cleaned and merged)
python/    analysis.ipynb
sql/       food_delivery_queries.sql
excel/     orders_analysis.xlsx
powerbi/   food_delivery_dashboard.pbix and screenshots/
```

## What I did
**Python:** cleaned and merged 3 datasets, fixed inconsistent city (`"Mumbai "`) and payment (`"upi"`) labels, handled 139 missing ratings, analyzed revenue, average order value, cancellations and delivery time by city, cuisine and payment method, detected order-value outliers with the IQR method, and visualized monthly trends.

**SQL:** 39 queries covering filtering, aggregation, `GROUP BY` / `HAVING`, `CASE WHEN`, inner and left joins, 3-table joins, subqueries, and a CTE with `RANK() OVER (PARTITION BY city)` for the top 3 restaurants per city.

**Excel:** looked up customer type, restaurant and cuisine with `XLOOKUP`, categorized orders as High / Medium / Low value, built a city-wise order status summary with `COUNTIFS`, and analyzed revenue with pivot tables.

**Power BI:** dashboard with KPI cards (total orders, delivered, cancelled, pending, sales, average order value, cancellation rate, delivery success, average delivery time, unique customers) and charts by payment method, cuisine and restaurant, filtered by slicers.

## Key findings
- Mumbai contributes about **51%** of the Rs. 10.96 lakh total revenue.
- **UPI** accounts for about **50%** of sales.
- Orders above Rs. 1,000 are **37%** of orders but bring about **56%** of revenue.
- **Maharashtrian** is the top cuisine by revenue (Rs. 2.33 lakh).
- **Multi-Cuisine** has the highest cancellation rate: **12.8%** vs 7.9% overall.
- Delivery time has almost no correlation with distance (**-0.03**), so delays are not driven by distance.
- Overall: 88.4% of orders delivered, 7.9% cancelled, average delivery time 34 minutes.

## Power BI dashboard
**KPI cards**

![KPI cards](powerbi/screenshots/kpi_cards.png)

**Revenue by city**

![Revenue by city](powerbi/screenshots/revenue_by_city.png)

**Revenue by cuisine**

![Revenue by cuisine](powerbi/screenshots/revenue_by_cuisine.png)

**Revenue by payment method**

![Revenue by payment method](powerbi/screenshots/payment_method.png)

**Revenue by restaurant**

![Revenue by restaurant](powerbi/screenshots/top_restaurants.png)

## How to run
1. Open `python/analysis.ipynb` in Jupyter (it reads the CSVs from `data/`).
2. Load the CSVs into MySQL (database `food_delivery`) and run `sql/food_delivery_queries.sql`.
3. Open `excel/orders_analysis.xlsx` in Excel and `powerbi/food_delivery_dashboard.pbix` in Power BI Desktop.

## About the data
A practice dataset of food delivery orders, used here for learning and portfolio purposes.
