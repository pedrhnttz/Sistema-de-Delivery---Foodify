PRAGMA foreign_keys = ON;

CREATE TABLE usuarios (
    id INTEGER NOT NULL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) UNIQUE
);

CREATE TABLE enderecos (
    id INTEGER NOT NULL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    postal_code VARCHAR(9) NOT NULL,
    street VARCHAR(150) NOT NULL,
    number VARCHAR(20) NOT NULL,
    complement VARCHAR(100),
    neighborhood VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(2) NOT NULL,
    latitude FLOAT NOT NULL,
    longitude FLOAT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE restaurantes (
    id INTEGER NOT NULL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    name VARCHAR(150) NOT NULL,
    food_type VARCHAR(100) NOT NULL,
    postal_code VARCHAR(9) NOT NULL,
    street VARCHAR(150) NOT NULL,
    number VARCHAR(20) NOT NULL,
    complement VARCHAR(100),
    neighborhood VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(2) NOT NULL,
    latitude FLOAT NOT NULL,
    longitude FLOAT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE produtos (
    id INTEGER NOT NULL PRIMARY KEY,
    restaurant_id INTEGER NOT NULL,
    name VARCHAR(150) NOT NULL,
    food_type VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id)
);

CREATE TABLE codigos_verificacao (
    id INTEGER NOT NULL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    code_hash VARCHAR(64) NOT NULL,
    expires_at DATETIME NOT NULL,
    used BOOLEAN NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE favoritos (
    id INTEGER NOT NULL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    restaurant_id INTEGER,
    product_id INTEGER,
    CONSTRAINT check_favorite_target CHECK (
        (restaurant_id IS NOT NULL AND product_id IS NULL)
        OR (restaurant_id IS NULL AND product_id IS NOT NULL)
    ),
    CONSTRAINT unique_user_restaurant_favorite UNIQUE (user_id, restaurant_id),
    CONSTRAINT unique_user_product_favorite UNIQUE (user_id, product_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE pedidos (
    id INTEGER NOT NULL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    address_id INTEGER,
    status VARCHAR(30) NOT NULL,
    payment_method VARCHAR(50),
    delivery_method VARCHAR(50),
    delivery_cost NUMERIC(10, 2),
    total NUMERIC(10, 2) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (address_id) REFERENCES addresses(id)
);

CREATE TABLE itens_pedido (
    id INTEGER NOT NULL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    CONSTRAINT unique_product_per_order UNIQUE (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);