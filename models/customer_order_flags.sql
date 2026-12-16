with customers as (
    select * from {{ref('customers')}}
)
select 
    customer_id, 
    first_order,
    number_of_orders,
    number_of_orders = 1 as is_one_time_customer
from customers