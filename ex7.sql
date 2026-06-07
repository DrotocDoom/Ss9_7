CREATE TABLE customers (
                           customer_id SERIAL PRIMARY KEY,
                           name VARCHAR(100) NOT NULL,
                           email VARCHAR(255) UNIQUE
);
CREATE TABLE orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT NOT NULL,
                        amount NUMERIC(12,2) NOT NULL CHECK (amount >= 0),
                        order_date DATE NOT NULL,
                        FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

INSERT INTO customers(name, email)
VALUES
    ('Nguyen Van A', 'a@gmail.com'),
    ('Tran Thi B', 'b@gmail.com');

INSERT INTO orders(customer_id, amount, order_date)
VALUES (1, 500000, CURRENT_DATE);


CREATE PROCEDURE add_order(p_customer_id INT, p_amount NUMERIC(12,2))
LANGUAGE plpgsql
AS $$
BEGIN
    IF NOT EXISTS (SELECT * FROM customers WHERE customer_id = p_customer_id) THEN
        RAISE EXCEPTION 'Customer with ID % does not exist', p_customer_id;
    END IF;

    INSERT INTO orders(customer_id, amount, order_date)
    VALUES (p_customer_id, p_amount, CURRENT_DATE);
END;
$$;

DO
$$
BEGIN
    CALL add_order(1, 250000);
    CALL add_order(3, 300000); -- This will raise an exception since customer
END;
$$;