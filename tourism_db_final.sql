-- Таблица стран
CREATE TABLE `countries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Таблица городов
CREATE TABLE `cities` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `country_id` int NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_cities_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Таблица типов туров
CREATE TABLE `tour_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Таблица услуг
CREATE TABLE `services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `price` decimal(10, 2) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `chk_price_positive` CHECK (`price` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Таблица заказов
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `client_name` varchar(100) NOT NULL,
  `country_id` int NOT NULL,
  `city_id` int NOT NULL,
  `tour_type_id` int NOT NULL,
  `service_id` int NOT NULL,
  `order_date` date NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_orders_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`),
  CONSTRAINT `fk_orders_city` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`),
  CONSTRAINT `fk_orders_type` FOREIGN KEY (`tour_type_id`) REFERENCES `tour_types` (`id`),
  CONSTRAINT `fk_orders_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. ВСТАВКА ДАННЫХ
INSERT INTO `countries` (`name`) VALUES ('Россия'), ('Турция');
INSERT INTO `cities` (`name`, `country_id`) VALUES ('Москва', 1), ('Анталья', 2);
INSERT INTO `tour_types` (`name`) VALUES ('Пляжный');
INSERT INTO `services` (`name`, `price`) VALUES ('Авиаперелет', 15000.00);

INSERT INTO `orders` (`client_name`, `country_id`, `city_id`, `tour_type_id`, `service_id`, `order_date`) 
VALUES ('Сидорова А.В.', 2, 2, 1, 1, CURDATE());

-- 4. ПРОВЕРКА РЕЗУЛЬТАТА (JOIN всех таблиц)
SELECT 
    o.`client_name`, 
    c.`name` AS country, 
    ct.`name` AS city, 
    tt.`name` AS tour_type, 
    s.`name` AS service, 
    s.`price`
FROM `orders` o
JOIN `countries` c ON o.`country_id` = c.`id`
JOIN `cities` ct ON o.`city_id` = ct.`id`
JOIN `tour_types` tt ON o.`tour_type_id` = tt.`id`
JOIN `services` s ON o.`service_id` = s.`id`;