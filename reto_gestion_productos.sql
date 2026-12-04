-- Reto: gestion de productos con procedimientos almacenados

USE tienda;

-- 1. Insertar un producto nuevo
DELIMITER $$
CREATE PROCEDURE sp_insertar_producto(
    IN p_nombre VARCHAR(100),
    IN p_precio DECIMAL(10,2),
    IN p_stock INT
)
BEGIN
    INSERT INTO productos (nombre, precio, stock)
    VALUES (p_nombre, p_precio, p_stock);
END $$
DELIMITER ;

CALL sp_insertar_producto('Camiseta', 45000, 20);


-- 2. Actualizar el precio de un producto por su id
DELIMITER $$
CREATE PROCEDURE sp_actualizar_precio(
    IN p_id INT,
    IN p_precio DECIMAL(10,2)
)
BEGIN
    UPDATE productos
    SET precio = p_precio
    WHERE id = p_id;
END $$
DELIMITER ;

CALL sp_actualizar_precio(1, 50000);


-- 3. Listar productos con stock menor al valor que se pasa
DELIMITER $$
CREATE PROCEDURE sp_stock_bajo(
    IN p_valor INT
)
BEGIN
    SELECT * FROM productos
    WHERE stock < p_valor;
END $$
DELIMITER ;

CALL sp_stock_bajo(10);
