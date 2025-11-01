CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

DELIMITER //
CREATE PROCEDURE create_order(IN p_user_id INT, IN p_product_id INT, IN p_quantity INT)
BEGIN
    DECLARE v_order_id INT;

    INSERT INTO orders(user_id) VALUES(p_user_id);
    SET v_order_id = LAST_INSERT_ID();

    INSERT INTO order_items(order_id, product_id, quantity)
    VALUES(v_order_id, p_product_id, p_quantity);

    UPDATE products
    SET stock = stock - p_quantity
    WHERE id = p_product_id;
END //
DELIMITER ;

CREATE TRIGGER check_stock BEFORE INSERT ON order_items
FOR EACH ROW
BEGIN
    IF (SELECT stock FROM products WHERE id = NEW.product_id) < NEW.quantity THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estoque insuficiente';
    END IF;
END;

CREATE VIEW user_orders AS
SELECT o.id AS order_id, u.name AS user_name, p.name AS product_name, oi.quantity
FROM orders o
JOIN users u ON o.user_id = u.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;




