select st.storename,sa.totalamount  
from stores as st inner join sales as sa
on st.storeid = sa.storeid
order by sa.totalamount desc
limit 3;

select sd.productid, sd.productname, sum(sd.quantity * sd.unitprice / sa.totalamount * 100) as price_ratio
from saledetails as sd inner join sales as sa
on sd.saleid = sa.saleid
where sa.storeid = 5 and year(sa.sale_date) = 2025
group by sd.productid, sd.productname;

select c.* ,sum(sa.totalamount) as totalspent
from customers as c inner join sales as sa
where year(sa.sale_date) = 2024
having totalspent > 10000
order by sum(sa.totalamount) desc;

	-- tạo index cho customerid và productid trong bảng sales để cải thiện hiệu suất truy vấn
