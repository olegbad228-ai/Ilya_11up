-- Вариант 15. Морозов Илья Алексеевич. Импортируйте в новую пустую БД utf8mb4.
-- Экспорт phpMyAdmin; CHECK и параметры хранения сверены с SHOW CREATE TABLE.
-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:13337
-- Время создания: Дек 23 2026 г., 12:26
-- Версия сервера: 8.4.13
-- Версия PHP: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `editorial_desk15`
--

-- --------------------------------------------------------

--
-- Структура таблицы `assets`
--

CREATE TABLE `assets` (
  `asset_id` int UNSIGNED NOT NULL,
  `file_name` varchar(110) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size_kib` int UNSIGNED NOT NULL,
  CONSTRAINT `ck_asset_size` CHECK ((`size_kib` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `assets`
--

INSERT INTO `assets` (`asset_id`, `file_name`, `mime_type`, `size_kib`) VALUES
(1, 'paper-press.webp', 'image/webp', 184),
(2, 'river-bridge.webp', 'image/webp', 226),
(3, 'kiln-tools.jpg', 'image/jpeg', 412),
(4, 'studio-door.webp', 'image/webp', 145),
(5, 'bark-strips.jpg', 'image/jpeg', 390);

-- --------------------------------------------------------

--
-- Структура таблицы `editors`
--

CREATE TABLE `editors` (
  `editor_id` int UNSIGNED NOT NULL,
  `display_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `editors`
--

INSERT INTO `editors` (`editor_id`, `display_name`, `email`) VALUES
(1, 'Анна Чекалина', 'anna@example.test'),
(2, 'Дамир Ахметов', 'damir@example.test'),
(3, 'Лада Котова', 'lada@example.test'),
(4, 'Марк Белов', 'mark@example.test');

-- --------------------------------------------------------

--
-- Структура таблицы `pages`
--

CREATE TABLE `pages` (
  `page_id` int UNSIGNED NOT NULL,
  `site_id` int UNSIGNED NOT NULL,
  `owner_id` int UNSIGNED NOT NULL,
  `slug` varchar(90) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stage` enum('draft','review','live') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `due_on` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `pages`
--

INSERT INTO `pages` (`page_id`, `site_id`, `owner_id`, `slug`, `title`, `stage`, `due_on`) VALUES
(1, 1, 1, 'paper-workshop', 'Как делают бумагу', 'live', '2026-12-10'),
(2, 2, 2, 'mill-route', 'Маршрут к старой мельнице', 'review', '2026-12-16'),
(3, 3, 1, 'clay-tools', 'Инструменты гончара', 'draft', '2026-12-18'),
(4, 1, 3, 'open-studio', 'День открытой мастерской', 'review', '2026-12-21'),
(5, 2, 2, 'winter-walk', 'Зимняя прогулка вдоль реки', 'live', '2026-12-12'),
(6, 3, 4, 'birch-bark', 'Секреты бересты', 'draft', '2026-12-22');

-- --------------------------------------------------------

--
-- Структура таблицы `page_assets`
--

CREATE TABLE `page_assets` (
  `page_id` int UNSIGNED NOT NULL,
  `asset_id` int UNSIGNED NOT NULL,
  `alt_text` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `page_assets`
--

INSERT INTO `page_assets` (`page_id`, `asset_id`, `alt_text`) VALUES
(1, 1, 'Деревянный пресс и лист ручной бумаги'),
(2, 2, 'Мост у начала тропы к мельнице'),
(3, 3, NULL),
(4, 1, 'Стол демонстрации ручной печати'),
(4, 4, NULL),
(5, 2, 'Пешеходный мост зимой'),
(6, 5, 'Берестяные полосы разной ширины');

-- --------------------------------------------------------

--
-- Структура таблицы `revisions`
--

CREATE TABLE `revisions` (
  `page_id` int UNSIGNED NOT NULL,
  `rev_no` smallint UNSIGNED NOT NULL,
  `author_id` int UNSIGNED NOT NULL,
  `changed_at` datetime NOT NULL,
  `effort_min` smallint UNSIGNED NOT NULL,
  `body_text` text COLLATE utf8mb4_unicode_ci NOT NULL,
  CONSTRAINT `ck_revision_effort` CHECK ((`effort_min` > 0)),
  CONSTRAINT `ck_revision_no` CHECK ((`rev_no` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `revisions`
--

INSERT INTO `revisions` (`page_id`, `rev_no`, `author_id`, `changed_at`, `effort_min`, `body_text`) VALUES
(1, 1, 1, '2026-12-05 10:00:00', 35, 'Волокно замачивают, а затем набирают массу на сетку.'),
(1, 2, 3, '2026-12-09 16:00:00', 15, 'Лист снимают с сетки на влажное сукно и отправляют под пресс.'),
(2, 1, 2, '2026-12-08 09:30:00', 45, 'Тропа к мельнице начинается у деревянного моста.'),
(2, 2, 2, '2026-12-13 12:20:00', 20, 'От моста нужно пройти вдоль левого берега до указателя.'),
(3, 1, 1, '2026-12-11 13:15:00', 30, 'Петля помогает снимать лишнюю глину со стенки сосуда.'),
(4, 1, 3, '2026-12-12 15:00:00', 25, 'В первой половине дня мастерская откроет печатный цех.'),
(5, 1, 2, '2026-12-07 10:10:00', 40, 'Зимняя тропа уходит от пристани к пешеходному мосту.'),
(6, 1, 4, '2026-12-14 14:45:00', 30, 'Перед плетением берестяные полосы сортируют по толщине.');

-- --------------------------------------------------------

--
-- Структура таблицы `seo_cards`
--

CREATE TABLE `seo_cards` (
  `page_id` int UNSIGNED NOT NULL,
  `search_title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_description` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `seo_cards`
--

INSERT INTO `seo_cards` (`page_id`, `search_title`, `meta_description`) VALUES
(1, 'Ручная бумага: путь от волокна до листа', 'Разбор этапов ручного литья бумаги в городской мастерской.'),
(2, 'Как дойти до старой мельницы', 'Пеший маршрут с ориентирами и смотровой площадкой.'),
(4, 'День открытой мастерской: программа', 'Расписание встреч с мастерами и условия записи.'),
(5, 'Зимний маршрут у реки', 'Описание короткой прогулки и доступных зимой троп.');

-- --------------------------------------------------------

--
-- Структура таблицы `sites`
--

CREATE TABLE `sites` (
  `site_id` int UNSIGNED NOT NULL,
  `site_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `host_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `sites`
--

INSERT INTO `sites` (`site_id`, `site_name`, `host_name`) VALUES
(1, 'Мастерская города', 'masterskaya.example'),
(2, 'Маршруты выходного дня', 'marshruty.example'),
(3, 'Атлас ремёсел', 'atlas.example');

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `v_editorial_queue`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `v_editorial_queue` (
`display_name` varchar(80)
,`due_on` date
,`page_id` int unsigned
,`site_name` varchar(80)
,`stage` enum('draft','review','live')
,`title` varchar(120)
);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`asset_id`),
  ADD UNIQUE KEY `uq_asset_file` (`file_name`);

--
-- Индексы таблицы `editors`
--
ALTER TABLE `editors`
  ADD PRIMARY KEY (`editor_id`),
  ADD UNIQUE KEY `uq_editor_email` (`email`);

--
-- Индексы таблицы `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`page_id`),
  ADD UNIQUE KEY `uq_page_path` (`site_id`,`slug`),
  ADD KEY `fk_page_owner` (`owner_id`);

--
-- Индексы таблицы `page_assets`
--
ALTER TABLE `page_assets`
  ADD PRIMARY KEY (`page_id`,`asset_id`),
  ADD KEY `fk_link_asset` (`asset_id`);

--
-- Индексы таблицы `revisions`
--
ALTER TABLE `revisions`
  ADD PRIMARY KEY (`page_id`,`rev_no`),
  ADD KEY `fk_revision_author` (`author_id`);

--
-- Индексы таблицы `seo_cards`
--
ALTER TABLE `seo_cards`
  ADD PRIMARY KEY (`page_id`);

--
-- Индексы таблицы `sites`
--
ALTER TABLE `sites`
  ADD PRIMARY KEY (`site_id`),
  ADD UNIQUE KEY `uq_site_host` (`host_name`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `assets`
--
ALTER TABLE `assets`
  MODIFY `asset_id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `editors`
--
ALTER TABLE `editors`
  MODIFY `editor_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `pages`
--
ALTER TABLE `pages`
  MODIFY `page_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `sites`
--
ALTER TABLE `sites`
  MODIFY `site_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- --------------------------------------------------------

--
-- Структура для представления `v_editorial_queue`
--
DROP TABLE IF EXISTS `v_editorial_queue`;

CREATE ALGORITHM=UNDEFINED SQL SECURITY INVOKER VIEW `v_editorial_queue`  AS SELECT `p`.`page_id` AS `page_id`, `p`.`title` AS `title`, `p`.`stage` AS `stage`, `p`.`due_on` AS `due_on`, `s`.`site_name` AS `site_name`, `e`.`display_name` AS `display_name` FROM ((`pages` `p` join `sites` `s` on((`s`.`site_id` = `p`.`site_id`))) join `editors` `e` on((`e`.`editor_id` = `p`.`owner_id`))) WHERE (`p`.`stage` <> 'live') ;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `pages`
--
ALTER TABLE `pages`
  ADD CONSTRAINT `fk_page_owner` FOREIGN KEY (`owner_id`) REFERENCES `editors` (`editor_id`),
  ADD CONSTRAINT `fk_page_site` FOREIGN KEY (`site_id`) REFERENCES `sites` (`site_id`);

--
-- Ограничения внешнего ключа таблицы `page_assets`
--
ALTER TABLE `page_assets`
  ADD CONSTRAINT `fk_link_asset` FOREIGN KEY (`asset_id`) REFERENCES `assets` (`asset_id`),
  ADD CONSTRAINT `fk_link_page` FOREIGN KEY (`page_id`) REFERENCES `pages` (`page_id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `revisions`
--
ALTER TABLE `revisions`
  ADD CONSTRAINT `fk_revision_author` FOREIGN KEY (`author_id`) REFERENCES `editors` (`editor_id`),
  ADD CONSTRAINT `fk_revision_page` FOREIGN KEY (`page_id`) REFERENCES `pages` (`page_id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `seo_cards`
--
ALTER TABLE `seo_cards`
  ADD CONSTRAINT `fk_seo_page` FOREIGN KEY (`page_id`) REFERENCES `pages` (`page_id`) ON DELETE CASCADE;
ALTER TABLE `assets` AUTO_INCREMENT=91;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
