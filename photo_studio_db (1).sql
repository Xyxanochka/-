-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Дек 14 2026 г., 16:38
-- Версия сервера: 10.11.19-MariaDB
-- Версия PHP: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `photo_studio_db`
--

DELIMITER $$
--
-- Процедуры
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `SimpleBackupCursor` ()   BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_id INT;
    DECLARE v_name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT `shoot_type_id`, `name` FROM `ShootTypes`;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_id, v_name;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO `shoottypes_backup` VALUES (v_id, v_name);
    END LOOP;
    CLOSE cur;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `SimpleCountCursor` ()   BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_id INT;
    DECLARE total INT DEFAULT 0;
    DECLARE cur CURSOR FOR SELECT `equipment_id` FROM `Equipment`;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    OPEN cur;
    count_loop: LOOP
        FETCH cur INTO v_id;
        IF done = 1 THEN
            LEAVE count_loop;
        END IF;
        SET total = total + 1;
    END LOOP;
    CLOSE cur;
    SELECT total AS `Всего_оборудования`;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `TheFirst` ()   BEGIN
    INSERT INTO `table_amg` (`report_date`, `avg_val`, `sum_val`, `max_val`, `min_val`) 
    SELECT 
        NOW(), 
        AVG(`duration_hours`), 
        SUM(`duration_hours`), 
        MAX(`duration_hours`), 
        MIN(`duration_hours`)
    FROM `Orders`;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `TheSecond` (IN `p_equip_id` INT, IN `p_status` VARCHAR(50))   BEGIN
    UPDATE `Equipment`
    SET `condition_status` = p_status
    WHERE `equipment_id` = p_equip_id;
END$$

--
-- Функции
--
CREATE DEFINER=`root`@`localhost` FUNCTION `Funky` () RETURNS INT(11) DETERMINISTIC BEGIN
    DECLARE total INT;
    SELECT SUM(`duration_hours`) INTO total FROM `Orders`;
    RETURN total;
END$$

CREATE DEFINER=`root`@`localhost` FUNCTION `Funky2` () RETURNS INT(11) DETERMINISTIC BEGIN
    DECLARE total_count INT;
    SELECT COUNT(*) INTO total_count FROM `Orders` WHERE `status` = 'Завершён';
    RETURN total_count;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Структура таблицы `clean_studio_analytics`
--

CREATE TABLE `clean_studio_analytics` (
  `client_name` varchar(255) DEFAULT NULL,
  `hall_id` int(11) DEFAULT 0,
  `hall_name` varchar(100),
  `shoot_date` date DEFAULT NULL,
  `hours` bigint(21) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `source_channel` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `clean_studio_analytics`
--

INSERT INTO `clean_studio_analytics` (`client_name`, `hall_id`, `hall_name`, `shoot_date`, `hours`, `amount`, `source_channel`) VALUES
('Алексей Смирнов', 1, 'Лофт', '2026-11-01', 2, 3000.00, 'VK'),
('Дмитрий Волков', 1, 'Лофт', '2026-11-03', 1, 1500.00, 'VK'),
('Максим Новиков', 1, 'Лофт', '2026-11-05', 2, 3000.00, 'Не указан'),
('Наталья Лебедева', 1, 'Лофт', '2026-11-08', 2, 3000.00, 'Поиск'),
('Светлана Егорова', 1, 'Лофт', '2026-11-10', 24, 50000.00, 'Рекомендация'),
('Юлия Семенова', 1, 'Лофт', '2026-11-12', 2, 3000.00, 'VK'),
('Марина Виноградова', 1, 'Лофт', '2026-11-14', 2, 4500.00, 'VK'),
('Денис Филиппов', 1, 'Лофт', '2026-11-17', 1, 1500.00, 'VK'),
('Алина Маркова', 1, 'Лофт', '2026-11-18', 2, 3000.00, 'VK'),
('Антон Комаров', 1, 'Лофт', '2026-11-21', 2, 3000.00, 'VK'),
('Елена Кузнецова', 2, 'Циклорама', '2026-11-02', 3, 6000.00, 'Рекомендация'),
('Татьяна Соколова', 2, 'Циклорама', '2026-11-06', 4, 8000.00, 'VK'),
('Артем Козлов', 2, 'Циклорама', '2026-11-09', 3, 6000.00, 'VK'),
('Роман Голубев', 2, 'Циклорама', '2026-11-13', 2, 4000.00, 'Не указан'),
('Виктория Воробьева', 2, 'Циклорама', '2026-11-16', 2, 4000.00, 'Поиск'),
('Ксения Белова', 2, 'Циклорама', '2026-11-20', 3, 6000.00, 'Поиск'),
('Ольга Морозова', 3, 'Дневной свет', '2026-11-04', 2, 3600.00, 'Поиск'),
('Игорь Попов', 3, 'Дневной свет', '2026-11-07', 2, 3600.00, 'Рекомендация'),
('Павел Павлов', 3, 'Дневной свет', '2026-11-11', 1, 1800.00, 'Поиск'),
('Кирилл Богданов', 3, 'Дневной свет', '2026-11-15', 3, 5400.00, 'Рекомендация'),
('Евгений Тарасов', 3, 'Дневной свет', '2026-11-19', 2, 3600.00, 'Рекомендация');

-- --------------------------------------------------------

--
-- Структура таблицы `clients`
--

CREATE TABLE `clients` (
  `client_id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `source_channel` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `clients`
--

INSERT INTO `clients` (`client_id`, `full_name`, `phone`, `email`, `source_channel`) VALUES
(1, 'Иван Иванов', '+7 (999) 111-22-33', 'ivan@mail.ru', 'VK'),
(2, 'Анна Петрова', '+7 (999) 444-55-66', 'anna@yandex.ru', 'Рекомендация'),
(3, 'Сергей Сидоров', '+7 (999) 777-88-99', 'sidorov@gmail.com', 'Поиск');

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `completedorders`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `completedorders` (
`order_id` int(11)
,`start_datetime` datetime
,`duration_hours` int(11)
,`status` varchar(50)
,`client_id` int(11)
,`hall_id` int(11)
,`shoot_type_id` int(11)
);

-- --------------------------------------------------------

--
-- Структура таблицы `equipment`
--

CREATE TABLE `equipment` (
  `equipment_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `condition_status` varchar(50) NOT NULL DEFAULT 'Исправно'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `equipment`
--

INSERT INTO `equipment` (`equipment_id`, `name`, `condition_status`) VALUES
(1, 'Свет: Софтбокс 90х120', 'Требует ремонта'),
(2, 'Техника: Фотоаппарат Canon 5D', 'Исправно'),
(3, 'Реквизит: Стул барный', 'Исправно'),
(4, 'Свет: Отражатель 5-в-1', 'В ремонте');

-- --------------------------------------------------------

--
-- Структура таблицы `halls`
--

CREATE TABLE `halls` (
  `hall_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `hourly_rate` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `halls`
--

INSERT INTO `halls` (`hall_id`, `name`, `hourly_rate`) VALUES
(1, 'Лофт', 1500.00),
(2, 'Циклорама', 2000.00),
(3, 'Дневной свет', 1800.00);

-- --------------------------------------------------------

--
-- Структура таблицы `orderequipment`
--

CREATE TABLE `orderequipment` (
  `order_id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `orderequipment`
--

INSERT INTO `orderequipment` (`order_id`, `equipment_id`) VALUES
(1, 1),
(1, 3),
(2, 2),
(3, 1);

--
-- Триггеры `orderequipment`
--
DELIMITER $$
CREATE TRIGGER `trg_after_delete_orderequipment` AFTER DELETE ON `orderequipment` FOR EACH ROW BEGIN
    UPDATE `Orders`
    SET `equipment_count` = `equipment_count` - 1
    WHERE `order_id` = OLD.`order_id`;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_after_insert_orderequipment` AFTER INSERT ON `orderequipment` FOR EACH ROW BEGIN
    UPDATE `Orders`
    SET `equipment_count` = `equipment_count` + 1
    WHERE `order_id` = NEW.`order_id`;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `start_datetime` datetime NOT NULL,
  `duration_hours` int(11) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Забронировано',
  `client_id` int(11) NOT NULL,
  `hall_id` int(11) NOT NULL,
  `shoot_type_id` int(11) NOT NULL,
  `equipment_count` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`order_id`, `start_datetime`, `duration_hours`, `status`, `client_id`, `hall_id`, `shoot_type_id`, `equipment_count`) VALUES
(1, '2026-11-01 10:00:00', 2, 'Завершён', 1, 1, 1, 2),
(2, '2026-11-01 13:00:00', 3, 'Завершён', 2, 2, 2, 1),
(3, '2026-11-02 15:00:00', 1, 'Завершён', 3, 1, 3, 1),
(4, '2026-11-05 18:00:00', 2, 'Отменён', 1, 3, 4, 0);

-- --------------------------------------------------------

--
-- Структура таблицы `raw_studio_analytics`
--

CREATE TABLE `raw_studio_analytics` (
  `row_id` int(11) NOT NULL,
  `ext_id` varchar(50) DEFAULT NULL,
  `client_name` varchar(255) DEFAULT NULL,
  `hall_raw` varchar(100) DEFAULT NULL,
  `shoot_date_raw` varchar(50) DEFAULT NULL,
  `hours_raw` varchar(50) DEFAULT NULL,
  `amount_raw` varchar(50) DEFAULT NULL,
  `channel_raw` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `raw_studio_analytics`
--

INSERT INTO `raw_studio_analytics` (`row_id`, `ext_id`, `client_name`, `hall_raw`, `shoot_date_raw`, `hours_raw`, `amount_raw`, `channel_raw`) VALUES
(1, 'EXT-101', 'Алексей Смирнов', 'Лофт', '01.11.2026', '2', '3 000,00', 'VK'),
(2, 'EXT-102', 'Елена Кузнецова', 'циклорама', '02.11.2026', '3', '6 000,00', 'Рекомендация'),
(3, 'EXT-102', 'Елена Кузнецова', 'циклорама', '02.11.2026', '3', '6 000,00', 'Рекомендация'),
(4, 'EXT-103', 'Дмитрий Волков', 'Зал Лофт', '03.11.2026', '1', '1 500,00', 'ВК'),
(5, 'EXT-104', 'Ольга Морозова', 'Дневной свет', '04.11.2026', NULL, '3 600,00', 'Поиск'),
(6, 'EXT-105', 'Максим Новиков', 'Лофт', '05.11.2026', '2', '3 000,00', NULL),
(7, 'EXT-106', 'Татьяна Соколова', 'Циклорама', '06.11.2026', '4', '8 000,00', 'VK'),
(8, 'EXT-107', 'Игорь Попов', 'дневной свет', '07.11.2026', '2', '3 600,00', 'Рекомендация'),
(9, 'EXT-108', 'Наталья Лебедева', 'Лофт', '08.11.2026', '2', '3 000,00', 'Поиск'),
(10, 'EXT-109', 'Артем Козлов', 'Циклорама', '09.11.2026', '3', '6 000,00', 'ВК'),
(11, 'EXT-110', 'Светлана Егорова', 'Зал Лофт', '10.11.2026', '24', '50 000,00', 'Рекомендация'),
(12, 'EXT-111', 'Павел Павлов', 'Дневной свет', '11.11.2026', '1', '1 800,00', 'Поиск'),
(13, 'EXT-112', 'Юлия Семенова', 'Лофт', '12.11.2026', '2', '3 000,00', 'VK'),
(14, 'EXT-113', 'Роман Голубев', 'циклорама', '13.11.2026', '2', '4 000,00', NULL),
(15, 'EXT-114', 'Марина Виноградова', 'Лофт', '14.11.2026', NULL, '4 500,00', 'VK'),
(16, 'EXT-115', 'Кирилл Богданов', 'Дневной свет', '15.11.2026', '3', '5 400,00', 'Рекомендация'),
(17, 'EXT-116', 'Виктория Воробьева', 'Циклорама', '16.11.2026', '2', '4 000,00', 'Поиск'),
(18, 'EXT-117', 'Денис Филиппов', 'Лофт', '17.11.2026', '1', '1 500,00', 'ВК'),
(19, 'EXT-118', 'Алина Маркова', 'Зал Лофт', '18.11.2026', '2', '3 000,00', 'VK'),
(20, 'EXT-119', 'Евгений Тарасов', 'Дневной свет', '19.11.2026', '2', '3 600,00', 'Рекомендация'),
(21, 'EXT-120', 'Ксения Белова', 'Циклорама', '20.11.2026', '3', '6 000,00', 'Поиск'),
(22, 'EXT-121', 'Антон Комаров', 'Лофт', '21.11.2026', '2', '3 000,00', 'VK');

-- --------------------------------------------------------

--
-- Структура таблицы `shoottypes`
--

CREATE TABLE `shoottypes` (
  `shoot_type_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `shoottypes`
--

INSERT INTO `shoottypes` (`shoot_type_id`, `name`) VALUES
(1, 'Портретная'),
(2, 'Семейная'),
(3, 'Предметная'),
(4, 'Коммерческая');

-- --------------------------------------------------------

--
-- Структура таблицы `shoottypes_backup`
--

CREATE TABLE `shoottypes_backup` (
  `shoot_type_id` int(11) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `shoottypes_backup`
--

INSERT INTO `shoottypes_backup` (`shoot_type_id`, `name`) VALUES
(1, 'Портретная'),
(2, 'Семейная'),
(3, 'Предметная'),
(4, 'Коммерческая');

-- --------------------------------------------------------

--
-- Структура таблицы `table_amg`
--

CREATE TABLE `table_amg` (
  `report_date` datetime DEFAULT NULL,
  `avg_val` float DEFAULT NULL,
  `sum_val` int(11) DEFAULT NULL,
  `max_val` int(11) DEFAULT NULL,
  `min_val` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `table_amg`
--

INSERT INTO `table_amg` (`report_date`, `avg_val`, `sum_val`, `max_val`, `min_val`) VALUES
('2026-12-14 20:23:33', 2, 8, 3, 1);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`client_id`);

--
-- Индексы таблицы `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`equipment_id`);

--
-- Индексы таблицы `halls`
--
ALTER TABLE `halls`
  ADD PRIMARY KEY (`hall_id`);

--
-- Индексы таблицы `orderequipment`
--
ALTER TABLE `orderequipment`
  ADD PRIMARY KEY (`order_id`,`equipment_id`),
  ADD KEY `fk_oe_equipment` (`equipment_id`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_orders_clients` (`client_id`),
  ADD KEY `fk_orders_halls` (`hall_id`),
  ADD KEY `fk_orders_shoot_types` (`shoot_type_id`),
  ADD KEY `idx_start_datetime` (`start_datetime`),
  ADD KEY `idx_orders_status` (`status`);

--
-- Индексы таблицы `raw_studio_analytics`
--
ALTER TABLE `raw_studio_analytics`
  ADD PRIMARY KEY (`row_id`);

--
-- Индексы таблицы `shoottypes`
--
ALTER TABLE `shoottypes`
  ADD PRIMARY KEY (`shoot_type_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `clients`
--
ALTER TABLE `clients`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `equipment`
--
ALTER TABLE `equipment`
  MODIFY `equipment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `halls`
--
ALTER TABLE `halls`
  MODIFY `hall_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `raw_studio_analytics`
--
ALTER TABLE `raw_studio_analytics`
  MODIFY `row_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT для таблицы `shoottypes`
--
ALTER TABLE `shoottypes`
  MODIFY `shoot_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

-- --------------------------------------------------------

--
-- Структура для представления `completedorders`
--
DROP TABLE IF EXISTS `completedorders`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `completedorders`  AS SELECT `orders`.`order_id` AS `order_id`, `orders`.`start_datetime` AS `start_datetime`, `orders`.`duration_hours` AS `duration_hours`, `orders`.`status` AS `status`, `orders`.`client_id` AS `client_id`, `orders`.`hall_id` AS `hall_id`, `orders`.`shoot_type_id` AS `shoot_type_id` FROM `orders` WHERE `orders`.`status` = 'Завершён' ;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `orderequipment`
--
ALTER TABLE `orderequipment`
  ADD CONSTRAINT `fk_oe_equipment` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_oe_orders` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ограничения внешнего ключа таблицы `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_clients` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_orders_halls` FOREIGN KEY (`hall_id`) REFERENCES `halls` (`hall_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_orders_shoot_types` FOREIGN KEY (`shoot_type_id`) REFERENCES `shoottypes` (`shoot_type_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
