
-- 1. AUTHORS
CREATE TABLE AUTHORS (
    author_id NUMBER(10),
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100),

    CONSTRAINT pk_authors PRIMARY KEY (author_id)
);


-- 2. BOOKS
CREATE TABLE BOOKS (
    book_id NUMBER(10),
    isbn VARCHAR2(20) NOT NULL,
    title VARCHAR2(150) NOT NULL,
    category VARCHAR2(50) NOT NULL,
    publisher VARCHAR2(100),
    publication_year NUMBER(4),
    price NUMBER(10,2) NOT NULL,

    CONSTRAINT pk_books PRIMARY KEY (book_id),
    CONSTRAINT uq_books_isbn UNIQUE (isbn),
    CONSTRAINT chk_books_price CHECK (price > 0)
);


-- 3. CUSTOMERS
CREATE TABLE CUSTOMERS (
    customer_id NUMBER(10),
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) NOT NULL,
    phone VARCHAR2(20),
    address VARCHAR2(250),

    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (email)
);


-- 4. BOOK_AUTHORS
CREATE TABLE BOOK_AUTHORS (
    book_id NUMBER(10),
    author_id NUMBER(10),

    CONSTRAINT pk_book_authors
        PRIMARY KEY (book_id, author_id),

    CONSTRAINT fk_ba_books
        FOREIGN KEY (book_id) REFERENCES BOOKS(book_id),

    CONSTRAINT fk_ba_authors
        FOREIGN KEY (author_id) REFERENCES AUTHORS(author_id)
);


-- 5. ORDERS
CREATE TABLE ORDERS (
    order_id NUMBER(10),
    customer_id NUMBER(10) NOT NULL,
    order_date DATE NOT NULL,
    order_status VARCHAR2(20) NOT NULL,

    CONSTRAINT pk_orders PRIMARY KEY (order_id),

    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(customer_id),

    CONSTRAINT chk_order_status
        CHECK (order_status IN ('PENDING', 'COMPLETED', 'CANCELLED'))
);


-- 6. ORDER_ITEMS
CREATE TABLE ORDER_ITEMS (
    order_item_id NUMBER(10),
    order_id NUMBER(10) NOT NULL,
    book_id NUMBER(10) NOT NULL,
    quantity NUMBER(5) NOT NULL,
    unit_price NUMBER(10,2) NOT NULL,

    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),

    CONSTRAINT fk_oi_orders
        FOREIGN KEY (order_id) REFERENCES ORDERS(order_id),

    CONSTRAINT fk_oi_books
        FOREIGN KEY (book_id) REFERENCES BOOKS(book_id),

    CONSTRAINT chk_order_quantity CHECK (quantity > 0),
    CONSTRAINT chk_order_unit_price CHECK (unit_price > 0)
);


-- 7. INVENTORY
CREATE TABLE INVENTORY (
    inventory_id NUMBER(10),
    book_id NUMBER(10) NOT NULL,
    stock_quantity NUMBER(10) NOT NULL,
    last_updated DATE NOT NULL,

    CONSTRAINT pk_inventory PRIMARY KEY (inventory_id),

    CONSTRAINT uq_inventory_book UNIQUE (book_id),

    CONSTRAINT fk_inventory_books
        FOREIGN KEY (book_id) REFERENCES BOOKS(book_id),

    CONSTRAINT chk_stock_quantity CHECK (stock_quantity >= 0)
);



INSERT ALL
    INTO AUTHORS VALUES (1, 'Humayun', 'Ahmed', 'humayun.ahmed@example.invalid')
    INTO AUTHORS VALUES (2, 'Muhammad Zafar', 'Iqbal', 'zafar.iqbal@example.invalid')
    INTO AUTHORS VALUES (3, 'Anisul', 'Hoque', 'anisul.hoque@example.invalid')
    INTO AUTHORS VALUES (4, 'Selina', 'Hossain', 'selina.hossain@example.invalid')
    INTO AUTHORS VALUES (5, 'Syed Shamsul', 'Haq', 'shamsul.haq@example.invalid')
    INTO AUTHORS VALUES (6, 'Akhtaruzzaman', 'Elias', 'akhtaruzzaman.elias@example.invalid')
    INTO AUTHORS VALUES (7, 'Shahidul', 'Zahir', 'shahidul.zahir@example.invalid')
    INTO AUTHORS VALUES (8, 'Imdadul Haq', 'Milon', 'imdadul.milon@example.invalid')
    INTO AUTHORS VALUES (9, 'Hasan', 'Azizul Huq', 'hasan.azizul@example.invalid')
    INTO AUTHORS VALUES (10, 'Syed', 'Mujtaba Ali', 'mujtaba.ali@example.invalid')
    INTO AUTHORS VALUES (11, 'Jibanananda', 'Das', 'jibanananda.das@example.invalid')
    INTO AUTHORS VALUES (12, 'Kazi Nazrul', 'Islam', 'nazrul.islam@example.invalid')
    INTO AUTHORS VALUES (13, 'Shamsur', 'Rahman', 'shamsur.rahman@example.invalid')
    INTO AUTHORS VALUES (14, 'Sufia', 'Kamal', 'sufia.kamal@example.invalid')
    INTO AUTHORS VALUES (15, 'Begum', 'Rokeya', 'begum.rokeya@example.invalid')
    INTO AUTHORS VALUES (16, 'Abu', 'Ishaq', 'abu.ishaq@example.invalid')
    INTO AUTHORS VALUES (17, 'Rashid', 'Haider', 'rashid.haider@example.invalid')
    INTO AUTHORS VALUES (18, 'Abul', 'Fazal', 'abul.fazal@example.invalid')
    INTO AUTHORS VALUES (19, 'Shawkat', 'Osman', 'shawkat.osman@example.invalid')
    INTO AUTHORS VALUES (20, 'Harishankar', 'Jaladas', 'harishankar.jaladas@example.invalid')
SELECT 1 FROM DUAL;

COMMIT;




INSERT ALL
    INTO BOOKS VALUES (1, '9789845020011', 'Nondito Noroke', 'Fiction', 'Anannya', 1972, 250)
    INTO BOOKS VALUES (2, '9789845020012', 'Shonkhonil Karagar', 'Fiction', 'Anannya', 1973, 280)
    INTO BOOKS VALUES (3, '9789845020013', 'Himu', 'Fiction', 'Anannya', 1993, 220)
    INTO BOOKS VALUES (4, '9789845020014', 'Misir Ali', 'Mystery', 'Anannya', 1985, 300)
    INTO BOOKS VALUES (5, '9789845020015', 'Aaj Robibar', 'Fiction', 'Anannya', 1990, 260)
    INTO BOOKS VALUES (6, '9789845020016', 'Ami Topu', 'Young Adult', 'Anannya', 2005, 320)
    INTO BOOKS VALUES (7, '9789845020017', 'Dipu Nombor Two', 'Adventure', 'Anannya', 1991, 280)
    INTO BOOKS VALUES (8, '9789845020018', 'Amar Bondhu Rashed', 'Young Adult', 'Anannya', 1994, 240)
    INTO BOOKS VALUES (9, '9789845020019', 'Maa', 'Fiction', 'Anannya', 1997, 300)
    INTO BOOKS VALUES (10, '9789845020020', 'Sei Somoy', 'Historical Fiction', 'Prothoma', 1984, 450)
    INTO BOOKS VALUES (11, '9789845020021', 'Pather Panchali', 'Fiction', 'Mitra and Ghosh', 1929, 350)
    INTO BOOKS VALUES (12, '9789845020022', 'Agnibeena', 'Poetry', 'Dey’s Publishing', 1922, 180)
    INTO BOOKS VALUES (13, '9789845020023', 'Banalata Sen', 'Poetry', 'Signet Press', 1942, 160)
    INTO BOOKS VALUES (14, '9789845020024', 'Sultana’s Dream', 'Science Fiction', 'Rokeya Rachanabali', 1905, 200)
    INTO BOOKS VALUES (15, '9789845020025', 'Surjo Dighal Bari', 'Fiction', 'Mowla Brothers', 1955, 300)
    INTO BOOKS VALUES (16, '9789845020026', 'Lalsalu', 'Fiction', 'Anannya', 1948, 280)
    INTO BOOKS VALUES (17, '9789845020027', 'Ekattorer Dinguli', 'Memoir', 'University Press Limited', 1986, 400)
    INTO BOOKS VALUES (18, '9789845020028', 'Chowrangi', 'Fiction', 'Mitra and Ghosh', 1962, 320)
    INTO BOOKS VALUES (19, '9789845020029', 'Kritodaser Hashi', 'Fiction', 'Anannya', 1962, 290)
    INTO BOOKS VALUES (20, '9789845020030', 'Deyal', 'Historical Fiction', 'Anannya', 2012, 350)
SELECT 1 FROM DUAL;

COMMIT;


INSERT ALL
    INTO AUTHORS VALUES (21, 'Sunil', 'Gangopadhyay', 'sunil.g@example.invalid')
    INTO AUTHORS VALUES (22, 'Bibhutibhushan', 'Bandyopadhyay', 'bibhuti.b@example.invalid')
    INTO AUTHORS VALUES (23, 'Syed', 'Waliullah', 'syed.w@example.invalid')
    INTO AUTHORS VALUES (24, 'Jahanara', 'Imam', 'jahanara.imam@example.invalid')
    INTO AUTHORS VALUES (25, 'Mani Shankar', 'Mukherjee', 'mani.m@example.invalid')
SELECT 1 FROM DUAL;

COMMIT;




INSERT ALL
    INTO BOOK_AUTHORS VALUES (1, 1)
    INTO BOOK_AUTHORS VALUES (2, 1)
    INTO BOOK_AUTHORS VALUES (3, 1)
    INTO BOOK_AUTHORS VALUES (4, 1)
    INTO BOOK_AUTHORS VALUES (5, 1)
    INTO BOOK_AUTHORS VALUES (6, 2)
    INTO BOOK_AUTHORS VALUES (7, 2)
    INTO BOOK_AUTHORS VALUES (8, 2)
    INTO BOOK_AUTHORS VALUES (9, 3)
    INTO BOOK_AUTHORS VALUES (10, 21)
    INTO BOOK_AUTHORS VALUES (11, 22)
    INTO BOOK_AUTHORS VALUES (12, 12)
    INTO BOOK_AUTHORS VALUES (13, 11)
    INTO BOOK_AUTHORS VALUES (14, 15)
    INTO BOOK_AUTHORS VALUES (15, 16)
    INTO BOOK_AUTHORS VALUES (16, 23)
    INTO BOOK_AUTHORS VALUES (17, 24)
    INTO BOOK_AUTHORS VALUES (18, 25)
    INTO BOOK_AUTHORS VALUES (19, 19)
    INTO BOOK_AUTHORS VALUES (20, 1)
SELECT 1 FROM DUAL;

COMMIT;



INSERT ALL
    INTO CUSTOMERS VALUES (1, 'Tanvir', 'Ahmed', 'tanvir.ahmed@example.invalid', '+8801000000001', 'Dhanmondi, Dhaka')
    INTO CUSTOMERS VALUES (2, 'Nusrat', 'Jahan', 'nusrat.jahan@example.invalid', '+8801000000002', 'Uttara, Dhaka')
    INTO CUSTOMERS VALUES (3, 'Sakib', 'Hasan', 'sakib.hasan@example.invalid', '+8801000000003', 'Mirpur, Dhaka')
    INTO CUSTOMERS VALUES (4, 'Farhana', 'Islam', 'farhana.islam@example.invalid', '+8801000000004', 'Mohammadpur, Dhaka')
    INTO CUSTOMERS VALUES (5, 'Mahmudul', 'Hasan', 'mahmudul.hasan@example.invalid', '+8801000000005', 'Agrabad, Chattogram')
    INTO CUSTOMERS VALUES (6, 'Samia', 'Akter', 'samia.akter@example.invalid', '+8801000000006', 'Panchlaish, Chattogram')
    INTO CUSTOMERS VALUES (7, 'Rakibul', 'Islam', 'rakibul.islam@example.invalid', '+8801000000007', 'Zindabazar, Sylhet')
    INTO CUSTOMERS VALUES (8, 'Maliha', 'Rahman', 'maliha.rahman@example.invalid', '+8801000000008', 'Shahjalal Upashahar, Sylhet')
    INTO CUSTOMERS VALUES (9, 'Fahim', 'Chowdhury', 'fahim.chowdhury@example.invalid', '+8801000000009', 'Shaheb Bazar, Rajshahi')
    INTO CUSTOMERS VALUES (10, 'Nabila', 'Sultana', 'nabila.sultana@example.invalid', '+8801000000010', 'Kazla, Rajshahi')
    INTO CUSTOMERS VALUES (11, 'Arif', 'Hossain', 'arif.hossain@example.invalid', '+8801000000011', 'Sonadanga, Khulna')
    INTO CUSTOMERS VALUES (12, 'Sumaiya', 'Khatun', 'sumaiya.khatun@example.invalid', '+8801000000012', 'Boyra, Khulna')
    INTO CUSTOMERS VALUES (13, 'Mehedi', 'Hasan', 'mehedi.hasan@example.invalid', '+8801000000013', 'Kotwali, Barishal')
    INTO CUSTOMERS VALUES (14, 'Tanjila', 'Akter', 'tanjila.akter@example.invalid', '+8801000000014', 'Sadar Road, Barishal')
    INTO CUSTOMERS VALUES (15, 'Shahriar', 'Kabir', 'shahriar.kabir@example.invalid', '+8801000000015', 'Jamal Khan, Chattogram')
    INTO CUSTOMERS VALUES (16, 'Ayesha', 'Siddika', 'ayesha.siddika@example.invalid', '+8801000000016', 'Bashundhara, Dhaka')
    INTO CUSTOMERS VALUES (17, 'Imran', 'Hossain', 'imran.hossain@example.invalid', '+8801000000017', 'Narayanganj Sadar, Narayanganj')
    INTO CUSTOMERS VALUES (18, 'Mim', 'Akter', 'mim.akter@example.invalid', '+8801000000018', 'Kandirpar, Cumilla')
    INTO CUSTOMERS VALUES (19, 'Rafi', 'Uddin', 'rafi.uddin@example.invalid', '+8801000000019', 'Sadar, Mymensingh')
    INTO CUSTOMERS VALUES (20, 'Sadia', 'Afrin', 'sadia.afrin@example.invalid', '+8801000000020', 'Sadar, Rangpur')
SELECT 1 FROM DUAL;

COMMIT;



INSERT ALL
    INTO ORDERS VALUES (1, 1, DATE '2026-12-01', 'COMPLETED')
    INTO ORDERS VALUES (2, 2, DATE '2026-12-02', 'COMPLETED')
    INTO ORDERS VALUES (3, 3, DATE '2026-12-03', 'COMPLETED')
    INTO ORDERS VALUES (4, 4, DATE '2026-12-04', 'PENDING')
    INTO ORDERS VALUES (5, 5, DATE '2026-12-05', 'COMPLETED')
    INTO ORDERS VALUES (6, 6, DATE '2026-12-06', 'COMPLETED')
    INTO ORDERS VALUES (7, 7, DATE '2026-12-07', 'CANCELLED')
    INTO ORDERS VALUES (8, 8, DATE '2026-12-08', 'COMPLETED')
    INTO ORDERS VALUES (9, 9, DATE '2026-12-09', 'PENDING')
    INTO ORDERS VALUES (10, 10, DATE '2026-12-10', 'COMPLETED')
    INTO ORDERS VALUES (11, 11, DATE '2026-11-15', 'COMPLETED')
    INTO ORDERS VALUES (12, 12, DATE '2026-11-18', 'COMPLETED')
    INTO ORDERS VALUES (13, 13, DATE '2026-11-20', 'CANCELLED')
    INTO ORDERS VALUES (14, 14, DATE '2026-11-22', 'COMPLETED')
    INTO ORDERS VALUES (15, 15, DATE '2026-11-25', 'PENDING')
    INTO ORDERS VALUES (16, 16, DATE '2026-10-10', 'COMPLETED')
    INTO ORDERS VALUES (17, 17, DATE '2026-10-15', 'COMPLETED')
    INTO ORDERS VALUES (18, 18, DATE '2026-10-20', 'COMPLETED')
    INTO ORDERS VALUES (19, 19, DATE '2026-09-12', 'CANCELLED')
    INTO ORDERS VALUES (20, 20, DATE '2026-09-20', 'COMPLETED')
SELECT 1 FROM DUAL;

COMMIT;



INSERT ALL
    -- Order 1: Tanvir Ahmed
    INTO ORDER_ITEMS VALUES (1, 1, 1, 2, 250)
    INTO ORDER_ITEMS VALUES (2, 1, 2, 1, 280)

    -- Order 2: Nusrat Jahan
    INTO ORDER_ITEMS VALUES (3, 2, 3, 1, 220)
    INTO ORDER_ITEMS VALUES (4, 2, 4, 1, 300)

    -- Order 3: Sakib Hasan
    INTO ORDER_ITEMS VALUES (5, 3, 1, 3, 250)
    INTO ORDER_ITEMS VALUES (6, 3, 5, 1, 260)

    -- Order 4: Farhana Islam
    INTO ORDER_ITEMS VALUES (7, 4, 6, 1, 320)

    -- Order 5: Mahmudul Hasan
    INTO ORDER_ITEMS VALUES (8, 5, 6, 2, 320)
    INTO ORDER_ITEMS VALUES (9, 5, 8, 1, 240)

    -- Order 6: Samia Akter
    INTO ORDER_ITEMS VALUES (10, 6, 2, 2, 280)
    INTO ORDER_ITEMS VALUES (11, 6, 1, 1, 250)

    -- Order 7: Rakibul Islam
    INTO ORDER_ITEMS VALUES (12, 7, 7, 1, 280)

    -- Order 8: Maliha Rahman
    INTO ORDER_ITEMS VALUES (13, 8, 8, 1, 240)
    INTO ORDER_ITEMS VALUES (14, 8, 3, 1, 220)

    -- Order 9: Fahim Chowdhury
    INTO ORDER_ITEMS VALUES (15, 9, 10, 1, 450)

    -- Order 10: Nabila Sultana
    INTO ORDER_ITEMS VALUES (16, 10, 9, 2, 300)
    INTO ORDER_ITEMS VALUES (17, 10, 20, 1, 350)

    -- Order 11: Arif Hossain
    INTO ORDER_ITEMS VALUES (18, 11, 11, 1, 350)
    INTO ORDER_ITEMS VALUES (19, 11, 13, 1, 160)

    -- Order 12: Sumaiya Khatun
    INTO ORDER_ITEMS VALUES (20, 12, 12, 2, 180)
    INTO ORDER_ITEMS VALUES (21, 12, 14, 1, 200)

    -- Order 13: Mehedi Hasan
    INTO ORDER_ITEMS VALUES (22, 13, 13, 1, 160)

    -- Order 14: Tanjila Akter
    INTO ORDER_ITEMS VALUES (23, 14, 14, 1, 200)

    -- Order 15: Shahriar Kabir
    INTO ORDER_ITEMS VALUES (24, 15, 15, 1, 300)

    -- Order 16: Ayesha Siddika
    INTO ORDER_ITEMS VALUES (25, 16, 16, 1, 280)
    INTO ORDER_ITEMS VALUES (26, 16, 10, 1, 450)

    -- Order 17: Imran Hossain
    INTO ORDER_ITEMS VALUES (27, 17, 17, 1, 400)

    -- Order 18: Mim Akter
    INTO ORDER_ITEMS VALUES (28, 18, 18, 1, 320)

    -- Order 19: Rafi Uddin
    INTO ORDER_ITEMS VALUES (29, 19, 19, 1, 290)

    -- Order 20: Sadia Afrin
    INTO ORDER_ITEMS VALUES (30, 20, 20, 1, 350)

SELECT 1 FROM DUAL;

COMMIT;



INSERT ALL
    INTO INVENTORY VALUES (1, 1, 12, DATE '2026-12-10')
    INTO INVENTORY VALUES (2, 2, 3, DATE '2026-12-10')
    INTO INVENTORY VALUES (3, 3, 8, DATE '2026-12-10')
    INTO INVENTORY VALUES (4, 4, 2, DATE '2026-12-10')
    INTO INVENTORY VALUES (5, 5, 15, DATE '2026-12-10')
    INTO INVENTORY VALUES (6, 6, 4, DATE '2026-12-10')
    INTO INVENTORY VALUES (7, 7, 10, DATE '2026-12-10')
    INTO INVENTORY VALUES (8, 8, 6, DATE '2026-12-10')
    INTO INVENTORY VALUES (9, 9, 1, DATE '2026-12-10')
    INTO INVENTORY VALUES (10, 10, 7, DATE '2026-12-10')
    INTO INVENTORY VALUES (11, 11, 14, DATE '2026-12-10')
    INTO INVENTORY VALUES (12, 12, 3, DATE '2026-12-10')
    INTO INVENTORY VALUES (13, 13, 9, DATE '2026-12-10')
    INTO INVENTORY VALUES (14, 14, 5, DATE '2026-12-10')
    INTO INVENTORY VALUES (15, 15, 2, DATE '2026-12-10')
    INTO INVENTORY VALUES (16, 16, 11, DATE '2026-12-10')
    INTO INVENTORY VALUES (17, 17, 4, DATE '2026-12-10')
    INTO INVENTORY VALUES (18, 18, 13, DATE '2026-12-10')
    INTO INVENTORY VALUES (19, 19, 6, DATE '2026-12-10')
    INTO INVENTORY VALUES (20, 20, 8, DATE '2026-12-10')
SELECT 1 FROM DUAL;

COMMIT;



--Query 1: Retrieve all books by a specific author

SELECT
    a.first_name || ' ' || a.last_name AS author_name,
    b.book_id,
    b.title,
    b.category,
    b.price
FROM AUTHORS a
JOIN BOOK_AUTHORS ba
    ON a.author_id = ba.author_id
JOIN BOOKS b
    ON ba.book_id = b.book_id
WHERE a.first_name = 'Humayun'
  AND a.last_name = 'Ahmed'
ORDER BY b.title;


--Query 2: Find books with low stock

SELECT
    b.book_id,
    b.title,
    i.stock_quantity
FROM BOOKS b
JOIN INVENTORY i
    ON b.book_id = i.book_id
WHERE i.stock_quantity < 5
ORDER BY i.stock_quantity;


--Query 3: Calculate total sales for the current month

SELECT
    NVL(SUM(oi.quantity * oi.unit_price), 0) AS total_sales
FROM ORDERS o
JOIN ORDER_ITEMS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'COMPLETED'
  AND o.order_date >= TRUNC(SYSDATE, 'MM')
  AND o.order_date < ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1);


--Query 4: Display the most frequently purchased book

SELECT
    b.book_id,
    b.title,
    SUM(oi.quantity) AS total_quantity_sold
FROM BOOKS b
JOIN ORDER_ITEMS oi
    ON b.book_id = oi.book_id
JOIN ORDERS o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'COMPLETED'
GROUP BY b.book_id, b.title
ORDER BY total_quantity_sold DESC
FETCH FIRST 1 ROW ONLY;





--Create the VIEW

CREATE OR REPLACE VIEW MONTHLY_REVENUE AS
SELECT
    TO_CHAR(o.order_date, 'YYYY-MM') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM ORDERS o
JOIN ORDER_ITEMS oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'COMPLETED'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM');



--Trigger 1

CREATE OR REPLACE TRIGGER TRG_INVENTORY_LAST_UPDATED
BEFORE INSERT OR UPDATE ON INVENTORY
FOR EACH ROW
BEGIN
    :NEW.last_updated := SYSDATE;
END;
/

--Trigger 2

CREATE OR REPLACE TRIGGER TRG_DEDUCT_STOCK_ON_SALE
AFTER UPDATE OF order_status ON ORDERS
FOR EACH ROW
DECLARE
    v_updated_rows NUMBER;
BEGIN
    IF :OLD.order_status = 'COMPLETED'
       AND :NEW.order_status <> 'COMPLETED' THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'A completed order cannot be reopened.'
        );
    END IF;

    IF :OLD.order_status <> 'COMPLETED'
       AND :NEW.order_status = 'COMPLETED' THEN

        FOR item IN (
            SELECT book_id, quantity
            FROM ORDER_ITEMS
            WHERE order_id = :NEW.order_id
        )
        LOOP
            UPDATE INVENTORY
            SET stock_quantity = stock_quantity - item.quantity
            WHERE book_id = item.book_id
              AND stock_quantity >= item.quantity;

            v_updated_rows := SQL%ROWCOUNT;

            IF v_updated_rows = 0 THEN
                RAISE_APPLICATION_ERROR(
                    -20001,
                    'Insufficient stock or inventory record missing for book ID '
                    || item.book_id
                );
            END IF;
        END LOOP;

    END IF;
END;
/