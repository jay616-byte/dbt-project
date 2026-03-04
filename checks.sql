select *
from dev_schema.ecommerce_sales
where customer_id is null
limit 10;

select *
from dev_schema.ecommerce_sales
where quantity < 0
limit 10;

select *
from dev_schema.ecommerce_sales
where price < 0
limit 10;

select *
from dev_schema.ecommerce_sales
where cast(order_date as date) > current_date
limit 10;

select *
from dev_schema.ecommerce_sales
where country not in ('US','UK','IN','DE','FR','CA','AU')
limit 10;

select transaction_id, count(*)
from dev_schema.ecommerce_sales
group by transaction_id
having count(*) > 1;