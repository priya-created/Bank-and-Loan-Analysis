create database banking;
use banking
select*from banking.accounts;
select*from banking.complaint;
select*from banking.customer_behaviours;
select*from banking.customers;
select*from banking.loan1;
select*from banking.transactions1;

##high income customers
select max(annual_income) from banking.customers;
## group by type
SELECT acount_type,COUNT(*) AS total_accounts FROM banking.accountss GROUP BY acount_type;
##highest account balance
select acount_id,max(balance) from banking.accountss group by acount_id order by acount_id;
##join customer and account 
 SELECT
    a.customer_id,a.account_id,a.account_type,a.balance,a.credit_limit,c.customer_id,c.age,c.gender,c.city,
    c.occupation,c.annual_income,c.customer_since,c.state
FROM banking.accounts AS a
INNER JOIN banking.customer AS c
ON a.customer_id = c.customer_id;

##case category customer risk
SELECT
    customer_id,
    satisfaction_score,
    CASE
        WHEN satisfaction_score <= 1 THEN 'Low Risk'
        WHEN satisfaction_score >= 3 THEN 'Medium Risk'
        ELSE 'High Risk'
    END AS customer_risk_category
FROM banking.complaint;
##count
select count(*) as total_customer from banking.customer;
##total transaction calculate
select sum(amount) as total_transaction from banking.transactions1;
##avg  loan amount
select avg(loan_amount) as avg_amount from banking.loan1;
##rank customer by balance
select customer_id,account_id,account_type,balance, rank() over (order by balance)  as cust_rank from banking.accounts;
