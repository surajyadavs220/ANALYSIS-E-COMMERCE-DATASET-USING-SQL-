# Create Customer analysis
# 1. Find Total customer
select count(*) as total_customers from customers;
# 2. Count of customer by gender
select gender, count(*) as total 
from customers
group by gender
# 3. Top cities with most customers
select city , count(*) as customer_count 
from customers
group by city
order by customer_count desc
# 4. Recently joined customers (last 30 days)
select * from customers where created_at >= now() - interval 30 day;
# 5. Top 10 state wise most customers
select state , count(*) as customer_count 
from customers
group by state
order by customer_count desc
limit 10;

