# Bookstore Management System 📚

A relational database project for a bookstore, with a web application built on **Oracle Database** and **Oracle APEX**. It manages books, authors, customers, orders and stock, and has separate **Admin** and **Customer** roles.

> Course project for **CSE302 – Database Systems**, East West University (Fall 2026).

## 🚀 Live Demo

**[Open the live app](https://oracleapex.com/ords/r/bookstore_project_302/bookstore-management-system79721581461852005372255024/login)**

- Click **Sign up** to create a free **Customer** account, then browse books, use the cart and place an order.
- The **Admin** side (dashboard, users, inventory and more) is shown in the screenshots below.
- The app runs on a free Oracle APEX workspace, so it may sometimes be unavailable. You can always rebuild it from this repo (see [Setup](#setup)).

## ✨ Features

- **Two roles:** Admins manage everything. Customers see only Books, My Orders and Cart.
- **Admin dashboard** with total books, customers, orders and revenue, a six-month sales chart, recent orders and featured books.
- **Books, Authors and Customers** pages with search, add, edit and delete.
- **Shopping cart and orders:** customers place orders, and each order shows its books, quantities and total.
- **Stock check:** a book cannot be added to the cart or ordered beyond the copies in stock.
- **Inventory page** with In Stock and Low Stock labels, and a low-stock notification bell.
- **Users page** where an Admin can switch an account between Admin and Customer.
- **Automatic stock update:** stock goes down when an order is marked Completed.
- Login and sign-up pages, and a sidebar that can be collapsed.

## 🗄️ Database Design

The database has **7 related tables**, designed with an E-R model and normalized to 3NF.

| Table | Purpose |
|---|---|
| `AUTHORS` | Book authors |
| `BOOKS` | Book catalogue: ISBN, title, category, publisher, year, price |
| `BOOK_AUTHORS` | Links books and authors (many-to-many) |
| `CUSTOMERS` | Customer details |
| `ORDERS` | One row per order, with date and status (Pending, Completed, Cancelled) |
| `ORDER_ITEMS` | Books in each order, with quantity and the price at the time of sale |
| `INVENTORY` | Stock quantity of each book |

**Relationships:** one customer places many orders, one order has many items, one book appears in many order items, books and authors are many-to-many, and each book has one inventory record.

**Constraints used:** primary keys, foreign keys, `UNIQUE` (ISBN, customer email, one inventory row per book), `NOT NULL`, and `CHECK` (price and quantities above zero, stock never negative, valid order status).

The app also uses an `APP_USERS` table (usernames, salted password hashes and roles) and an authentication package for login.

### View: `MONTHLY_REVENUE`

```sql
CREATE OR REPLACE VIEW MONTHLY_REVENUE AS
SELECT TO_CHAR(o.order_date, 'YYYY-MM') AS sales_month,
       SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM ORDERS o
JOIN ORDER_ITEMS oi ON o.order_id = oi.order_id
WHERE o.order_status = 'COMPLETED'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM');
```

### Triggers

- `TRG_INVENTORY_LAST_UPDATED`: sets the last-updated date whenever stock changes.
- `TRG_DEDUCT_STOCK_ON_SALE`: reduces stock when an order becomes Completed, rejects the change if stock is not enough, and does not allow a completed order to be reopened.

### Example query: books with low stock

```sql
SELECT b.book_id, b.title, i.stock_quantity
FROM BOOKS b
JOIN INVENTORY i ON b.book_id = i.book_id
WHERE i.stock_quantity < 5
ORDER BY i.stock_quantity;
```

## 📸 Screenshots

### Login and Sign Up
<p align="center">
  <img src="screenshots/login.png" width="48%" alt="Login page">
  <img src="screenshots/signup.png" width="48%" alt="Sign up page">
</p>

### Admin Dashboard
<p align="center">
  <img src="screenshots/dashboard.png" width="90%" alt="Admin dashboard">
</p>

### Books and Orders
<p align="center">
  <img src="screenshots/books.png" width="48%" alt="Books page">
  <img src="screenshots/orders.png" width="48%" alt="Orders page">
</p>

### Order Details and Inventory
<p align="center">
  <img src="screenshots/order-details.png" width="48%" alt="Order details">
  <img src="screenshots/inventory.png" width="48%" alt="Inventory page">
</p>

### Users (Admin) and Customer View
<p align="center">
  <img src="screenshots/users.png" width="48%" alt="Users page">
  <img src="screenshots/customer-view.png" width="48%" alt="Customer view">
</p>

## ⚙️ Setup

You need a free Oracle APEX workspace (for example at [apex.oracle.com](https://apex.oracle.com)).

1. **Create the database objects.** In **SQL Workshop > SQL Scripts**, upload and run `database/bookstore_schema_and_data.sql`. It creates the tables, sample data, the view and the triggers.
2. **Create the login objects.** Run `database/app_users_and_auth.sql` the same way. It creates the user table and the login package.
3. **Import the app.** In **App Builder > Import**, choose the file in `apex-app/` and install it, using your own schema.
4. **Run the app.** Open the app, sign up, and log in as a Customer.
5. **Create an Admin (optional).** Run this in **SQL Commands**, with your own details:
   ```sql
   BEGIN
     bookstore_auth.create_admin('your_username', 'you@example.com', 'choose_a_password');
     COMMIT;
   END;
   /
   ```

## Project Structure

```
bookstore-database-system/
├── apex-app/       Exported Oracle APEX application
├── database/       SQL scripts (tables, sample data, view, triggers)
├── screenshots/    Images of the app
└── README.md
```

## Built With

Oracle Database · Oracle APEX · SQL and PL/SQL
