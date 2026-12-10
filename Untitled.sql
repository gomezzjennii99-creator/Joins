/* 1. List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name. */

select
	productid,
	productname,
	unitprice,
	p. categoryname
    categoryname
from
	products p
	join categories c on(c.categoryid = p.categoryid)
 order by
	categoryname, productname;



/* 2. List the product id, product name, unit price and supplier name of all products
that cost more than $75. Order by product name. */
select
	productid,
    productname,
    unitprice,
    companyname as SupplierName
from
		products p
        join supplier s on(supplierid = p.suppierid )
where 
	unitprice > 75
order by 
		productname;
/* 3. List the product id, product name, unit price, category name, and supplier name
of every product. Order by product name.*/
select
	productid,
    productname,
    unitprice,
    categoryname,
    companyname as suppliername
from    
	products p
    join categories c on (c.categoryid = p.categoryid)
    join supplier s on(supplierid = p.suppierid )
 order by  
	productname;
    

/*
4. What is the product name(s) and categories of the most expensive products?
HINT: Find the max price in a subquery and then use that in your more complex
query that joins products with categories.*/
select
	productname,
	categoryname,
    concat("s", round(unitprice, 2)) as Price
from
	product p
    Join categories c ON (c.categoryid = p.categoryid)
where
	unitprice = (
    
    
    select
		max(unitprice)
	from
		products p 
	
		);
    

/*
5. List the order id, ship name, ship address, and shipping company name of every
order that shipped to Germany.*/
select
	orderid,
    shipname,
    shipadress,
    shipcountry
from 
	orders o
    join shippers s on (o.shipvia = s.shipperid)
where
    shipcountry = "germnany";
    


/*
6. List the order id, order date, ship name, ship address of all orders that ordered
"Sasquatch Ale
*/

select
	o.orderid,
    orderdate,
    shipname,
    shipadress,
    productid
from    
	orders o
    join `order details` od on (od.orderid = o.orderid)
    join product p on (p.productid = od.productid)
where 
		productname = "sasquatch ale"
    
    