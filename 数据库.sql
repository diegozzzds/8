-- phpMyAdmin SQL Dump
-- version 5.1.3
-- https://www.phpmyadmin.net/
--
-- 主机： localhost
-- 生成日期： 2025-11-15 01:13:33
-- 服务器版本： 5.7.40
-- PHP 版本： 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 数据库： `sd3`
--

-- --------------------------------------------------------

--
-- 表的结构 `fz_admin`
--

CREATE TABLE `fz_admin` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL COMMENT '关联的用户ID',
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `real_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  `role` int(11) NOT NULL DEFAULT '0' COMMENT '角色：0-管理员，1-代理',
  `service_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '客服链接',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- 转存表中的数据 `fz_admin`
--

INSERT INTO `fz_admin` (`id`, `user_id`, `username`, `password`, `real_name`, `email`, `mobile`, `avatar`, `status`, `role`, `service_url`, `created_at`, `updated_at`) VALUES
(1, NULL, 'admin', '$2a$10$MZcH5MCTulSLrmum9aJ60uZMrwrgKwlUE3F.Gb.TtnBvany3WrTE2', '管理员', '1231232131@qq.cpm', '18811112222', '', 1, 0, '1234', '2025-02-10 17:29:17', '2025-08-14 05:46:54'),
(2, NULL, 'daili01', '$2a$10$QcaEDmHZkCkOzc6bWpQ9UuuiCkTqblp.A/HGZDGrVy3TOxl7wIKJ.', 'daili01', 'daili01@qq.com', '13300001111', NULL, 1, 1, 'https://baidu.com', '2025-07-07 23:50:23', '2025-07-10 20:22:51');

-- --------------------------------------------------------

--
-- 表的结构 `fz_admin_log`
--

CREATE TABLE `fz_admin_log` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `ip` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `params` text COLLATE utf8mb4_unicode_ci,
  `action` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int(11) NOT NULL,
  `response` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- 表的结构 `fz_config`
--

CREATE TABLE `fz_config` (
  `id` int(10) UNSIGNED NOT NULL COMMENT '主键ID',
  `key` varchar(64) NOT NULL COMMENT '配置项键名',
  `value` varchar(255) NOT NULL COMMENT '配置项值',
  `description` varchar(255) DEFAULT NULL COMMENT '配置说明',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='网站配置表';

--
-- 转存表中的数据 `fz_config`
--

INSERT INTO `fz_config` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES
(1, 'site_name', 'TK', '网站名称', '2025-07-03 23:17:55', '2025-11-14 23:13:15'),
(2, 'service_url', 'https://kefu.example.com', '客服链接', '2025-07-03 23:17:55', '2025-07-05 17:54:54'),
(3, 'withdraw_fee', '0.03', '提现手续费，百分比小数，如0.03代表3%', '2025-07-03 23:17:55', '2025-07-03 23:17:55'),
(4, 'invite_reward_level1', '0.15', '一级奖励邀请，百分比小数，如0.15代表15%', '2025-07-03 23:17:55', '2025-07-03 23:17:55'),
(5, 'invite_reward_level2', '0.1', '二级奖励邀请，百分比小数，如0.10代表10%', '2025-07-03 23:17:55', '2025-07-05 17:44:04'),
(6, 'invite_reward_level3', '0.05', '三级奖励邀请，百分比小数，如0.05代表5%', '2025-07-03 23:17:55', '2025-07-03 23:17:55'),
(7, 'order_start_time', '00:02', '抢单开始时间', '2025-07-04 03:05:59', '2025-07-08 01:11:08'),
(8, 'order_end_time', '23:59', '抢单结束时间', '2025-07-04 03:05:59', '2025-07-05 23:17:35'),
(9, 'order_daily_limit', '1000', '每日任务数', '2025-07-04 03:05:59', '2025-07-05 23:16:20'),
(10, 'task_rate', '0.5', '默认任务利率，用于设置新用户的初始任务利率', '2025-07-05 22:37:04', '2025-07-05 23:11:41');

-- --------------------------------------------------------

--
-- 表的结构 `fz_money_log`
--

CREATE TABLE `fz_money_log` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL COMMENT '管理员ID',
  `related_user_id` int(11) DEFAULT NULL COMMENT '关联用户ID（佣金来源用户）',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `type` tinyint(1) NOT NULL COMMENT '类型 1-充值 2-提现 3-佣金收入 4-订单支出 5-系统调整',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  `before_balance` decimal(10,2) NOT NULL COMMENT '变动前余额',
  `after_balance` decimal(10,2) NOT NULL COMMENT '变动后余额',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `order_id` varchar(50) DEFAULT NULL COMMENT '关联订单号',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态 0-失败 1-成功 2-处理中',
  `ip` varchar(50) DEFAULT NULL COMMENT '操作IP',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='余额日志表';

--
-- 转存表中的数据 `fz_money_log`
--

INSERT INTO `fz_money_log` (`id`, `admin_id`, `related_user_id`, `user_id`, `type`, `amount`, `before_balance`, `after_balance`, `remark`, `order_id`, `status`, `ip`, `created_at`, `updated_at`) VALUES
(1, 2, NULL, 3, 2, '-10.00', '49.00', '39.00', '提现申请，金额10，手续费0.3', NULL, 2, NULL, '2025-10-09 16:04:07', '2025-10-09 16:04:07'),
(2, NULL, NULL, 3, 1, '10.00', '39.00', '49.00', '123', NULL, 1, 'localhost', '2025-10-09 16:04:26', '2025-10-09 16:04:26'),
(3, 2, NULL, 3, 2, '-10.00', '49.00', '39.00', '提现申请，金额10，手续费0.3', NULL, 2, NULL, '2025-10-09 17:04:40', '2025-10-09 17:04:40'),
(4, 2, NULL, 3, 4, '-129.99', '39.00', '-90.99', '创建幸运订单，订单号RKSZF6A77RHHV7EON1，金额129.99', 'RKSZF6A77RHHV7EON1', 1, NULL, '2025-10-09 18:17:26', '2025-10-09 18:17:26'),
(5, 1, NULL, 3, 1, '100.00', '-90.99', '9.01', '23', NULL, 1, 'localhost', '2025-10-09 18:17:54', '2025-10-09 18:17:54'),
(6, 2, NULL, 3, 5, '129.99', '9.01', '139.00', '订单返还本金，订单号RKSZF6A77RHHV7EON1', 'RKSZF6A77RHHV7EON1', 1, NULL, '2025-10-09 18:17:55', '2025-10-09 18:17:55'),
(7, 2, NULL, 3, 3, '1.96', '139.00', '140.96', '订单佣金，订单号RKSZF6A77RHHV7EON1', 'RKSZF6A77RHHV7EON1', 1, NULL, '2025-10-09 18:17:55', '2025-10-09 18:17:55'),
(8, 2, NULL, 3, 4, '-139.86', '140.96', '1.10', '创建订单，订单号EUMXR9CSQMLZOND3D5，金额139.86', 'EUMXR9CSQMLZOND3D5', 1, NULL, '2025-10-09 18:17:59', '2025-10-09 18:17:59'),
(9, 2, NULL, 3, 5, '139.86', '1.10', '140.96', '订单返还本金，订单号EUMXR9CSQMLZOND3D5', 'EUMXR9CSQMLZOND3D5', 1, NULL, '2025-10-09 18:18:00', '2025-10-09 18:18:00'),
(10, 2, NULL, 3, 3, '2.10', '140.96', '143.06', '订单佣金，订单号EUMXR9CSQMLZOND3D5', 'EUMXR9CSQMLZOND3D5', 1, NULL, '2025-10-09 18:18:00', '2025-10-09 18:18:00'),
(11, 2, NULL, 3, 4, '-89.99', '143.06', '53.07', '创建订单，订单号GVQCJQL5FJV4UEFTIM，金额89.99', 'GVQCJQL5FJV4UEFTIM', 1, NULL, '2025-10-09 18:23:20', '2025-10-09 18:23:20'),
(12, 2, NULL, 3, 5, '89.99', '53.07', '143.06', '订单返还本金，订单号GVQCJQL5FJV4UEFTIM', 'GVQCJQL5FJV4UEFTIM', 1, NULL, '2025-10-09 18:23:24', '2025-10-09 18:23:24'),
(13, 2, NULL, 3, 3, '1.35', '143.06', '144.41', '订单佣金，订单号GVQCJQL5FJV4UEFTIM', 'GVQCJQL5FJV4UEFTIM', 1, NULL, '2025-10-09 18:23:24', '2025-10-09 18:23:24'),
(14, 2, NULL, 3, 4, '-99.98', '144.41', '44.43', '创建订单，订单号85OIJFE65JATH7ZYOC，金额99.98', '85OIJFE65JATH7ZYOC', 1, NULL, '2025-10-09 18:23:27', '2025-10-09 18:23:27'),
(15, 2, NULL, 3, 5, '99.98', '44.43', '144.41', '订单返还本金，订单号85OIJFE65JATH7ZYOC', '85OIJFE65JATH7ZYOC', 1, NULL, '2025-10-09 18:23:28', '2025-10-09 18:23:28'),
(16, 2, NULL, 3, 3, '1.50', '144.41', '145.91', '订单佣金，订单号85OIJFE65JATH7ZYOC', '85OIJFE65JATH7ZYOC', 1, NULL, '2025-10-09 18:23:28', '2025-10-09 18:23:28'),
(17, 2, NULL, 3, 4, '-89.99', '145.91', '55.92', '创建订单，订单号GJIE0AWYQN8CC87J9L，金额89.99', 'GJIE0AWYQN8CC87J9L', 1, NULL, '2025-10-09 18:23:30', '2025-10-09 18:23:30'),
(18, 2, NULL, 3, 5, '89.99', '55.92', '145.91', '订单返还本金，订单号GJIE0AWYQN8CC87J9L', 'GJIE0AWYQN8CC87J9L', 1, NULL, '2025-10-09 18:23:32', '2025-10-09 18:23:32'),
(19, 2, NULL, 3, 3, '1.35', '145.91', '147.26', '订单佣金，订单号GJIE0AWYQN8CC87J9L', 'GJIE0AWYQN8CC87J9L', 1, NULL, '2025-10-09 18:23:32', '2025-10-09 18:23:32'),
(20, 2, NULL, 3, 4, '-147.06', '147.26', '0.20', '创建订单，订单号OMOBGR0YYP3QSEGVFJ，金额147.06', 'OMOBGR0YYP3QSEGVFJ', 1, NULL, '2025-10-09 18:23:35', '2025-10-09 18:23:35'),
(21, 2, NULL, 3, 5, '147.06', '0.20', '147.26', '订单返还本金，订单号OMOBGR0YYP3QSEGVFJ', 'OMOBGR0YYP3QSEGVFJ', 1, NULL, '2025-10-09 18:23:36', '2025-10-09 18:23:36'),
(22, 2, NULL, 3, 3, '2.21', '147.26', '149.47', '订单佣金，订单号OMOBGR0YYP3QSEGVFJ', 'OMOBGR0YYP3QSEGVFJ', 1, NULL, '2025-10-09 18:23:36', '2025-10-09 18:23:36'),
(23, 2, NULL, 3, 4, '-139.96', '149.47', '9.51', '创建订单，订单号FILM4106RZ1FZBNZ7L，金额139.96', 'FILM4106RZ1FZBNZ7L', 1, NULL, '2025-10-09 18:23:39', '2025-10-09 18:23:39'),
(24, 2, NULL, 3, 5, '139.96', '9.51', '149.47', '订单返还本金，订单号FILM4106RZ1FZBNZ7L', 'FILM4106RZ1FZBNZ7L', 1, NULL, '2025-10-09 18:23:39', '2025-10-09 18:23:39'),
(25, 2, NULL, 3, 3, '2.10', '149.47', '151.57', '订单佣金，订单号FILM4106RZ1FZBNZ7L', 'FILM4106RZ1FZBNZ7L', 1, NULL, '2025-10-09 18:23:39', '2025-10-09 18:23:39'),
(26, 2, NULL, 3, 4, '-34.99', '151.57', '116.58', '创建连续订单，订单号RB46IMB0HOXYRKYV2A，金额34.99', 'RB46IMB0HOXYRKYV2A', 1, NULL, '2025-10-09 18:23:43', '2025-10-09 18:23:43'),
(27, 2, NULL, 3, 5, '34.99', '116.58', '151.57', '订单返还本金，订单号RB46IMB0HOXYRKYV2A', 'RB46IMB0HOXYRKYV2A', 1, NULL, '2025-10-09 18:23:43', '2025-10-09 18:23:43'),
(28, 2, NULL, 3, 3, '2.10', '151.57', '153.67', '订单佣金，订单号RB46IMB0HOXYRKYV2A', 'RB46IMB0HOXYRKYV2A', 1, NULL, '2025-10-09 18:23:43', '2025-10-09 18:23:43'),
(29, 2, NULL, 3, 4, '-153.45', '153.67', '0.22', '创建订单，订单号04MLCRTB0R4TIFNJI5，金额153.45', '04MLCRTB0R4TIFNJI5', 1, NULL, '2025-10-09 18:23:46', '2025-10-09 18:23:46'),
(30, 2, NULL, 3, 5, '153.45', '0.22', '153.67', '订单返还本金，订单号04MLCRTB0R4TIFNJI5', '04MLCRTB0R4TIFNJI5', 1, NULL, '2025-10-09 18:23:47', '2025-10-09 18:23:47'),
(31, 2, NULL, 3, 3, '2.30', '153.67', '155.97', '订单佣金，订单号04MLCRTB0R4TIFNJI5', '04MLCRTB0R4TIFNJI5', 1, NULL, '2025-10-09 18:23:47', '2025-10-09 18:23:47'),
(32, 2, NULL, 3, 4, '-15999.99', '155.97', '-15844.02', '创建连续订单，订单号LDOWLGSRYIKQ4EZCLC，金额15999.99', 'LDOWLGSRYIKQ4EZCLC', 1, NULL, '2025-10-09 18:24:26', '2025-10-09 18:24:26'),
(33, 1, NULL, 3, 1, '16000.00', '-15844.02', '155.98', '10', NULL, 1, 'localhost', '2025-10-09 18:24:59', '2025-10-09 18:24:59'),
(34, 2, NULL, 3, 5, '15999.99', '155.98', '16155.97', '订单返还本金，订单号LDOWLGSRYIKQ4EZCLC', 'LDOWLGSRYIKQ4EZCLC', 1, NULL, '2025-10-09 18:25:00', '2025-10-09 18:25:00'),
(35, 2, NULL, 3, 3, '6.41', '16155.97', '16162.38', '订单佣金，订单号LDOWLGSRYIKQ4EZCLC', 'LDOWLGSRYIKQ4EZCLC', 1, NULL, '2025-10-09 18:25:00', '2025-10-09 18:25:00'),
(36, 2, NULL, 3, 4, '-16618.40', '16162.38', '-456.02', '创建幸运订单，订单号B20WA9KZDM0R65MFUW，金额16618.4', 'B20WA9KZDM0R65MFUW', 1, NULL, '2025-10-09 18:25:30', '2025-10-09 18:25:30'),
(37, 1, NULL, 3, 1, '600.00', '-456.02', '143.98', '1', NULL, 1, 'localhost', '2025-10-10 16:44:47', '2025-10-10 16:44:47'),
(38, 2, NULL, 3, 5, '16618.40', '143.98', '16762.38', '订单返还本金，订单号B20WA9KZDM0R65MFUW', 'B20WA9KZDM0R65MFUW', 1, NULL, '2025-10-10 16:44:50', '2025-10-10 16:44:50'),
(39, 2, NULL, 3, 3, '4.54', '16762.38', '16766.92', '订单佣金，订单号B20WA9KZDM0R65MFUW', 'B20WA9KZDM0R65MFUW', 1, NULL, '2025-10-10 16:44:50', '2025-10-10 16:44:50'),
(40, 2, NULL, 3, 4, '-4989.46', '5000.00', '10.54', '创建订单，订单号0ETBQRN15WM7JJRV4M，金额4989.46', '0ETBQRN15WM7JJRV4M', 1, NULL, '2025-10-10 16:45:19', '2025-10-10 16:45:19'),
(41, 2, NULL, 3, 5, '4989.46', '10.54', '5000.00', '订单返还本金，订单号0ETBQRN15WM7JJRV4M', '0ETBQRN15WM7JJRV4M', 1, NULL, '2025-10-10 16:45:23', '2025-10-10 16:45:23'),
(42, 2, NULL, 3, 3, '74.84', '5000.00', '5074.84', '订单佣金，订单号0ETBQRN15WM7JJRV4M', '0ETBQRN15WM7JJRV4M', 1, NULL, '2025-10-10 16:45:23', '2025-10-10 16:45:23'),
(43, 2, NULL, 3, 4, '-5068.31', '5074.84', '6.53', '创建订单，订单号0I116OFV89EY3MRH8S，金额5068.31', '0I116OFV89EY3MRH8S', 1, NULL, '2025-10-10 16:45:33', '2025-10-10 16:45:33'),
(44, 2, NULL, 3, 5, '5068.31', '6.53', '5074.84', '订单返还本金，订单号0I116OFV89EY3MRH8S', '0I116OFV89EY3MRH8S', 1, NULL, '2025-10-10 16:45:34', '2025-10-10 16:45:34'),
(45, 2, NULL, 3, 3, '76.02', '5074.84', '5150.86', '订单佣金，订单号0I116OFV89EY3MRH8S', '0I116OFV89EY3MRH8S', 1, NULL, '2025-10-10 16:45:34', '2025-10-10 16:45:34'),
(46, 2, NULL, 3, 4, '-4799.88', '5150.86', '350.98', '创建订单，订单号BIX5XOHW1RLO8I7Z00，金额4799.88', 'BIX5XOHW1RLO8I7Z00', 1, NULL, '2025-10-10 16:46:00', '2025-10-10 16:46:00'),
(47, 2, NULL, 3, 5, '4799.88', '350.98', '5150.86', '订单返还本金，订单号BIX5XOHW1RLO8I7Z00', 'BIX5XOHW1RLO8I7Z00', 1, NULL, '2025-10-10 16:46:01', '2025-10-10 16:46:01'),
(48, 2, NULL, 3, 3, '72.00', '5150.86', '5222.86', '订单佣金，订单号BIX5XOHW1RLO8I7Z00', 'BIX5XOHW1RLO8I7Z00', 1, NULL, '2025-10-10 16:46:01', '2025-10-10 16:46:01'),
(49, 2, NULL, 3, 4, '-5217.10', '5222.86', '5.76', '创建订单，订单号24WWUYWSX40US8PEN6，金额5217.1', '24WWUYWSX40US8PEN6', 1, NULL, '2025-10-10 16:46:03', '2025-10-10 16:46:03'),
(50, 2, NULL, 3, 5, '5217.10', '5.76', '5222.86', '订单返还本金，订单号24WWUYWSX40US8PEN6', '24WWUYWSX40US8PEN6', 1, NULL, '2025-10-10 16:46:04', '2025-10-10 16:46:04'),
(51, 2, NULL, 3, 3, '78.26', '5222.86', '5301.12', '订单佣金，订单号24WWUYWSX40US8PEN6', '24WWUYWSX40US8PEN6', 1, NULL, '2025-10-10 16:46:04', '2025-10-10 16:46:04'),
(52, 2, NULL, 3, 4, '-5299.92', '5301.12', '1.20', '创建订单，订单号FEZ8GGZSFK8D9PRKIF，金额5299.92', 'FEZ8GGZSFK8D9PRKIF', 1, NULL, '2025-10-10 16:47:42', '2025-10-10 16:47:42'),
(53, 2, NULL, 3, 5, '5299.92', '1.20', '5301.12', '订单返还本金，订单号FEZ8GGZSFK8D9PRKIF', 'FEZ8GGZSFK8D9PRKIF', 1, NULL, '2025-10-10 16:47:45', '2025-10-10 16:47:45'),
(54, 2, NULL, 3, 3, '79.50', '5301.12', '5380.62', '订单佣金，订单号FEZ8GGZSFK8D9PRKIF', 'FEZ8GGZSFK8D9PRKIF', 1, NULL, '2025-10-10 16:47:45', '2025-10-10 16:47:45'),
(55, 2, NULL, 3, 4, '-5374.08', '5380.62', '6.54', '创建订单，订单号S0FL7L3KDJMYAOCO4V，金额5374.08', 'S0FL7L3KDJMYAOCO4V', 1, NULL, '2025-10-10 16:49:08', '2025-10-10 16:49:08'),
(56, 2, NULL, 3, 5, '5374.08', '6.54', '5380.62', '订单返还本金，订单号S0FL7L3KDJMYAOCO4V', 'S0FL7L3KDJMYAOCO4V', 1, NULL, '2025-10-10 16:49:09', '2025-10-10 16:49:09'),
(57, 2, NULL, 3, 3, '80.61', '5380.62', '5461.23', '订单佣金，订单号S0FL7L3KDJMYAOCO4V', 'S0FL7L3KDJMYAOCO4V', 1, NULL, '2025-10-10 16:49:09', '2025-10-10 16:49:09'),
(58, 2, NULL, 3, 4, '-5431.03', '5461.23', '30.20', '创建订单，订单号STMESLEA4Q1B7EWBSV，金额5431.03', 'STMESLEA4Q1B7EWBSV', 1, NULL, '2025-10-10 16:49:11', '2025-10-10 16:49:11'),
(59, 2, NULL, 3, 5, '5431.03', '30.20', '5461.23', '订单返还本金，订单号STMESLEA4Q1B7EWBSV', 'STMESLEA4Q1B7EWBSV', 1, NULL, '2025-10-10 16:49:12', '2025-10-10 16:49:12'),
(60, 2, NULL, 3, 3, '81.47', '5461.23', '5542.70', '订单佣金，订单号STMESLEA4Q1B7EWBSV', 'STMESLEA4Q1B7EWBSV', 1, NULL, '2025-10-10 16:49:12', '2025-10-10 16:49:12'),
(61, 2, NULL, 3, 4, '-5518.62', '5542.70', '24.08', '创建订单，订单号U02DGQ8U5VEYYZ54O2，金额5518.62', 'U02DGQ8U5VEYYZ54O2', 1, NULL, '2025-10-10 16:49:14', '2025-10-10 16:49:14'),
(62, 2, NULL, 3, 5, '5518.62', '24.08', '5542.70', '订单返还本金，订单号U02DGQ8U5VEYYZ54O2', 'U02DGQ8U5VEYYZ54O2', 1, NULL, '2025-10-10 16:49:15', '2025-10-10 16:49:15'),
(63, 2, NULL, 3, 3, '82.78', '5542.70', '5625.48', '订单佣金，订单号U02DGQ8U5VEYYZ54O2', 'U02DGQ8U5VEYYZ54O2', 1, NULL, '2025-10-10 16:49:15', '2025-10-10 16:49:15'),
(64, 2, NULL, 3, 4, '-6624.48', '5625.48', '-999.00', '创建幸运订单，订单号ZB1XFLWUCAA2XD8L30，金额6624.48', 'ZB1XFLWUCAA2XD8L30', 1, NULL, '2025-10-11 02:37:13', '2025-10-11 02:37:13'),
(65, 1, NULL, 3, 1, '1000.00', '-999.00', '1.00', '10', NULL, 1, 'localhost', '2025-10-11 02:38:47', '2025-10-11 02:38:47'),
(66, 2, NULL, 3, 5, '6624.48', '1.00', '6625.48', '订单返还本金，订单号ZB1XFLWUCAA2XD8L30', 'ZB1XFLWUCAA2XD8L30', 1, NULL, '2025-10-11 02:38:50', '2025-10-11 02:38:50'),
(67, 2, NULL, 3, 3, '4.54', '6625.48', '6630.02', '订单佣金，订单号ZB1XFLWUCAA2XD8L30', 'ZB1XFLWUCAA2XD8L30', 1, NULL, '2025-10-11 02:38:50', '2025-10-11 02:38:50'),
(68, 2, NULL, 3, 4, '-12764.03', '6630.02', '-6134.01', '创建幸运订单，订单号ZS1UJE1IMMSAM3XWE3，金额12764.03', 'ZS1UJE1IMMSAM3XWE3', 1, NULL, '2025-10-11 02:39:25', '2025-10-11 02:39:25'),
(69, 1, NULL, 3, 1, '123.00', '-6134.01', '-6011.01', '2', NULL, 1, 'localhost', '2025-10-11 16:47:16', '2025-10-11 16:47:16'),
(70, 1, NULL, 3, 1, '10.00', '-5878.01', '-5868.01', '管理员增加余额', NULL, 1, 'localhost', '2025-10-11 16:50:09', '2025-10-11 16:50:09'),
(71, 2, NULL, 3, 5, '12764.03', '0.00', '12764.03', '订单返还本金，订单号ZS1UJE1IMMSAM3XWE3', 'ZS1UJE1IMMSAM3XWE3', 1, NULL, '2025-10-11 16:50:57', '2025-10-11 16:50:57'),
(72, 2, NULL, 3, 3, '100.00', '12764.03', '12864.03', '订单佣金，订单号ZS1UJE1IMMSAM3XWE3', 'ZS1UJE1IMMSAM3XWE3', 1, NULL, '2025-10-11 16:50:57', '2025-10-11 16:50:57'),
(73, 2, NULL, 3, 4, '-21838.13', '12864.03', '-8974.10', '创建幸运订单，订单号M88YCC7PNHK7IATSLI，金额21838.13', 'M88YCC7PNHK7IATSLI', 1, NULL, '2025-10-11 16:51:31', '2025-10-11 16:51:31'),
(74, 2, NULL, 3, 5, '21838.13', '0.00', '21838.13', '订单返还本金，订单号M88YCC7PNHK7IATSLI', 'M88YCC7PNHK7IATSLI', 1, NULL, '2025-10-11 16:57:06', '2025-10-11 16:57:06'),
(75, 2, NULL, 3, 3, '4.54', '21838.13', '21842.67', '订单佣金，订单号M88YCC7PNHK7IATSLI', 'M88YCC7PNHK7IATSLI', 1, NULL, '2025-10-11 16:57:06', '2025-10-11 16:57:06'),
(76, 2, NULL, 3, 4, '-145541.77', '21842.67', '-123699.10', '创建幸运订单，订单号YF0OXO4ANCHGMWZSVW，金额145541.77', 'YF0OXO4ANCHGMWZSVW', 1, NULL, '2025-10-11 16:57:25', '2025-10-11 16:57:25'),
(77, 2, NULL, 6, 4, '-989.67', '1000.00', '10.33', '创建订单，订单号B2ZCWL0EXEBY5RB9Z9，金额989.67', 'B2ZCWL0EXEBY5RB9Z9', 1, NULL, '2025-11-03 16:33:15', '2025-11-03 16:33:15'),
(78, 2, NULL, 6, 5, '989.67', '10.33', '1000.00', '订单返还本金，订单号B2ZCWL0EXEBY5RB9Z9', 'B2ZCWL0EXEBY5RB9Z9', 1, NULL, '2025-11-03 16:33:16', '2025-11-03 16:33:16'),
(79, 2, NULL, 6, 3, '4.95', '1000.00', '1004.95', '订单佣金，订单号B2ZCWL0EXEBY5RB9Z9', 'B2ZCWL0EXEBY5RB9Z9', 1, NULL, '2025-11-03 16:33:16', '2025-11-03 16:33:16'),
(80, 2, NULL, 6, 4, '-799.99', '1004.95', '204.96', '创建订单，订单号2KM87B3H4XPAVOV59R，金额799.99', '2KM87B3H4XPAVOV59R', 1, NULL, '2025-11-03 16:33:19', '2025-11-03 16:33:19'),
(81, 2, NULL, 6, 5, '799.99', '204.96', '1004.95', '订单返还本金，订单号2KM87B3H4XPAVOV59R', '2KM87B3H4XPAVOV59R', 1, NULL, '2025-11-03 16:33:19', '2025-11-03 16:33:19'),
(82, 2, NULL, 6, 3, '4.00', '1004.95', '1008.95', '订单佣金，订单号2KM87B3H4XPAVOV59R', '2KM87B3H4XPAVOV59R', 1, NULL, '2025-11-03 16:33:19', '2025-11-03 16:33:19'),
(83, 2, NULL, 6, 4, '-909.93', '1008.95', '99.02', '创建订单，订单号1GWRBAMLC0KAZFY0YK，金额909.93', '1GWRBAMLC0KAZFY0YK', 1, NULL, '2025-11-03 16:35:35', '2025-11-03 16:35:35'),
(84, 2, NULL, 6, 5, '909.93', '99.02', '1008.95', '订单返还本金，订单号1GWRBAMLC0KAZFY0YK', '1GWRBAMLC0KAZFY0YK', 1, NULL, '2025-11-03 16:35:55', '2025-11-03 16:35:55'),
(85, 2, NULL, 6, 3, '4.55', '1008.95', '1013.50', '订单佣金，订单号1GWRBAMLC0KAZFY0YK', '1GWRBAMLC0KAZFY0YK', 1, NULL, '2025-11-03 16:35:55', '2025-11-03 16:35:55'),
(86, 2, NULL, 6, 4, '-1012.91', '1013.50', '0.59', '创建订单，订单号KI6KG2V50UEALESWVI，金额1012.91', 'KI6KG2V50UEALESWVI', 1, NULL, '2025-11-03 16:35:58', '2025-11-03 16:35:58'),
(87, 2, NULL, 6, 5, '1012.91', '0.59', '1013.50', '订单返还本金，订单号KI6KG2V50UEALESWVI', 'KI6KG2V50UEALESWVI', 1, NULL, '2025-11-03 16:35:58', '2025-11-03 16:35:58'),
(88, 2, NULL, 6, 3, '5.06', '1013.50', '1018.56', '订单佣金，订单号KI6KG2V50UEALESWVI', 'KI6KG2V50UEALESWVI', 1, NULL, '2025-11-03 16:35:58', '2025-11-03 16:35:58'),
(89, 2, NULL, 6, 4, '-1008.99', '1018.56', '9.57', '创建订单，订单号M3GRFCAYMB3PGTKTK5，金额1008.99', 'M3GRFCAYMB3PGTKTK5', 1, NULL, '2025-11-14 15:48:05', '2025-11-14 15:48:05'),
(90, 2, NULL, 6, 5, '1008.99', '9.57', '1018.56', '订单返还本金，订单号M3GRFCAYMB3PGTKTK5', 'M3GRFCAYMB3PGTKTK5', 1, NULL, '2025-11-14 15:48:07', '2025-11-14 15:48:07'),
(91, 2, NULL, 6, 3, '5.04', '1018.56', '1023.60', '订单佣金，订单号M3GRFCAYMB3PGTKTK5', 'M3GRFCAYMB3PGTKTK5', 1, NULL, '2025-11-14 15:48:07', '2025-11-14 15:48:07');

-- --------------------------------------------------------

--
-- 表的结构 `fz_order`
--

CREATE TABLE `fz_order` (
  `id` int(11) NOT NULL,
  `admin_id` int(11) DEFAULT NULL COMMENT '管理员ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `order_id` varchar(50) NOT NULL COMMENT '订单号',
  `task_force` int(11) NOT NULL DEFAULT '0' COMMENT '任务组',
  `product_id` int(11) NOT NULL COMMENT '商品ID',
  `product_name` varchar(255) NOT NULL COMMENT '商品名',
  `product_pic` varchar(255) DEFAULT NULL COMMENT '商品图',
  `product_price` decimal(10,2) NOT NULL COMMENT '商品价格',
  `order_nums` int(11) NOT NULL DEFAULT '1' COMMENT '订单数量',
  `order_price` decimal(10,2) NOT NULL COMMENT '订单总价',
  `order_commission` decimal(10,2) NOT NULL COMMENT '订单佣金',
  `is_lucky` tinyint(4) NOT NULL DEFAULT '0' COMMENT '幸运订单 0-否 1-是',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '状态 0-已派单 1-已完成 2-待结算 3-已冻结 4-已解冻 5-待反佣',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

--
-- 转存表中的数据 `fz_order`
--

INSERT INTO `fz_order` (`id`, `admin_id`, `user_id`, `order_id`, `task_force`, `product_id`, `product_name`, `product_pic`, `product_price`, `order_nums`, `order_price`, `order_commission`, `is_lucky`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 3, 'RKSZF6A77RHHV7EON1', 1, 212, 'Women\'s Wrist Watch', '/uploads/2025/07/04/1751643033065_20936.jpg', '129.99', 1, '129.99', '1.96', 1, 1, '2025-10-09 18:17:26', '2025-10-09 18:17:55'),
(2, 2, 3, 'EUMXR9CSQMLZOND3D5', 1, 75, 'Fine Mesh Strainer', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/fine-mesh-strainer/thumbnail.webp', '9.99', 14, '139.86', '2.10', 0, 1, '2025-10-09 18:17:59', '2025-10-09 18:18:00'),
(3, 2, 3, 'GVQCJQL5FJV4UEFTIM', 1, 111, 'Brown Leather Belt Watch', 'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/thumbnail.webp', '89.99', 1, '89.99', '1.35', 0, 1, '2025-10-09 18:23:20', '2025-10-09 18:23:24'),
(4, 2, 3, '85OIJFE65JATH7ZYOC', 1, 167, 'Iron Golf', 'https://cdn.dummyjson.com/product-images/sports-accessories/iron-golf/thumbnail.webp', '49.99', 2, '99.98', '1.50', 0, 1, '2025-10-09 18:23:27', '2025-10-09 18:23:28'),
(5, 2, 3, 'GJIE0AWYQN8CC87J9L', 1, 111, 'Brown Leather Belt Watch', 'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/thumbnail.webp', '89.99', 1, '89.99', '1.35', 0, 1, '2025-10-09 18:23:30', '2025-10-09 18:23:32'),
(6, 2, 3, 'OMOBGR0YYP3QSEGVFJ', 1, 44, 'Green Bell Pepper', 'https://cdn.dummyjson.com/product-images/groceries/green-bell-pepper/thumbnail.webp', '1.29', 114, '147.06', '2.21', 0, 1, '2025-10-09 18:23:35', '2025-10-09 18:23:36'),
(7, 2, 3, 'FILM4106RZ1FZBNZ7L', 1, 207, 'Red Shoes', 'https://cdn.dummyjson.com/product-images/womens-shoes/red-shoes/thumbnail.webp', '34.99', 4, '139.96', '2.10', 0, 1, '2025-10-09 18:23:39', '2025-10-09 18:23:39'),
(8, 2, 3, 'RB46IMB0HOXYRKYV2A', 1, 207, 'Red Shoes', 'https://cdn.dummyjson.com/product-images/womens-shoes/red-shoes/thumbnail.webp', '34.99', 1, '34.99', '2.10', 0, 1, '2025-10-09 18:23:43', '2025-10-09 18:23:43'),
(9, 2, 3, '04MLCRTB0R4TIFNJI5', 1, 60, 'Water', 'https://cdn.dummyjson.com/product-images/groceries/water/thumbnail.webp', '0.99', 155, '153.45', '2.30', 0, 1, '2025-10-09 18:23:46', '2025-10-09 18:23:47'),
(10, 2, 3, 'LDOWLGSRYIKQ4EZCLC', 1, 209, 'Rolex Cellini Moonphase', 'https://cdn.dummyjson.com/product-images/womens-watches/rolex-cellini-moonphase/thumbnail.webp', '15999.99', 1, '15999.99', '6.41', 0, 1, '2025-10-09 18:24:26', '2025-10-09 18:25:00'),
(11, 2, 3, 'B20WA9KZDM0R65MFUW', 1, 208, 'IWC Ingenieur Automatic Steel', 'https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/thumbnail.webp', '3323.68', 5, '16618.40', '4.54', 1, 1, '2025-10-09 18:25:30', '2025-10-10 16:44:50'),
(12, 2, 3, '0ETBQRN15WM7JJRV4M', 1, 78, 'Grater Black', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/grater-black/thumbnail.webp', '10.99', 454, '4989.46', '74.84', 0, 1, '2025-10-10 16:45:19', '2025-10-10 16:45:23'),
(13, 2, 3, '0I116OFV89EY3MRH8S', 1, 200, 'Green Crystal Earring', 'https://cdn.dummyjson.com/product-images/womens-jewellery/green-crystal-earring/thumbnail.webp', '29.99', 169, '5068.31', '76.02', 0, 1, '2025-10-10 16:45:33', '2025-10-10 16:45:34'),
(14, 2, 3, 'BIX5XOHW1RLO8I7Z00', 1, 144, 'Oppo F19 Pro Plus', 'https://cdn.dummyjson.com/product-images/smartphones/oppo-f19-pro-plus/thumbnail.webp', '399.99', 12, '4799.88', '72.00', 0, 1, '2025-10-10 16:46:00', '2025-10-10 16:46:01'),
(15, 2, 3, '24WWUYWSX40US8PEN6', 1, 165, 'Football', 'https://cdn.dummyjson.com/product-images/sports-accessories/football/thumbnail.webp', '17.99', 290, '5217.10', '78.26', 0, 1, '2025-10-10 16:46:03', '2025-10-10 16:46:04'),
(16, 2, 3, 'FEZ8GGZSFK8D9PRKIF', 1, 160, 'Cricket Ball', 'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-ball/thumbnail.webp', '12.99', 408, '5299.92', '79.50', 0, 1, '2025-10-10 16:47:42', '2025-10-10 16:47:45'),
(17, 2, 3, 'S0FL7L3KDJMYAOCO4V', 1, 105, 'Men Check Shirt', 'https://cdn.dummyjson.com/product-images/mens-shirts/men-check-shirt/thumbnail.webp', '27.99', 192, '5374.08', '80.61', 0, 1, '2025-10-10 16:49:08', '2025-10-10 16:49:09'),
(18, 2, 3, 'STMESLEA4Q1B7EWBSV', 1, 3, 'Mens Cotton Jacket', 'https://fakestoreapi.com/img/71li-ujtlUL._AC_UX679_.jpg', '55.99', 97, '5431.03', '81.47', 0, 1, '2025-10-10 16:49:11', '2025-10-10 16:49:12'),
(19, 2, 3, 'U02DGQ8U5VEYYZ54O2', 1, 159, 'Basketball Rim', 'https://cdn.dummyjson.com/product-images/sports-accessories/basketball-rim/thumbnail.webp', '39.99', 138, '5518.62', '82.78', 0, 1, '2025-10-10 16:49:14', '2025-10-10 16:49:15'),
(20, 2, 3, 'ZB1XFLWUCAA2XD8L30', 1, 208, 'IWC Ingenieur Automatic Steel', 'https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/thumbnail.webp', '999.00', 6, '6624.48', '4.54', 1, 1, '2025-10-11 02:37:13', '2025-10-11 02:38:50'),
(21, 2, 3, 'ZS1UJE1IMMSAM3XWE3', 1, 208, 'IWC Ingenieur Automatic Steel', 'https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/thumbnail.webp', '6134.01', 2, '12764.03', '100.00', 1, 1, '2025-10-11 02:39:25', '2025-10-11 16:50:57'),
(22, 2, 3, 'M88YCC7PNHK7IATSLI', 2, 208, 'IWC Ingenieur Automatic Steel', 'https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/thumbnail.webp', '8974.10', 2, '21838.13', '4.54', 1, 1, '2025-10-11 16:51:31', '2025-10-11 16:57:06'),
(23, 2, 3, 'YF0OXO4ANCHGMWZSVW', 2, 208, 'IWC Ingenieur Automatic Steel', 'https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/thumbnail.webp', '48513.92', 3, '145541.77', '4.54', 1, 0, '2025-10-11 16:57:25', '2025-10-11 16:57:25'),
(24, 2, 6, 'B2ZCWL0EXEBY5RB9Z9', 0, 206, 'Pampi Shoes', 'https://cdn.dummyjson.com/product-images/womens-shoes/pampi-shoes/thumbnail.webp', '29.99', 33, '989.67', '4.95', 0, 1, '2025-11-03 16:33:15', '2025-11-03 16:33:16'),
(25, 2, 6, '2KM87B3H4XPAVOV59R', 0, 35, 'Wooden Bathroom Sink With Mirror', 'https://cdn.dummyjson.com/product-images/furniture/wooden-bathroom-sink-with-mirror/thumbnail.webp', '799.99', 1, '799.99', '4.00', 0, 1, '2025-11-03 16:33:19', '2025-11-03 16:33:19'),
(26, 2, 6, '1GWRBAMLC0KAZFY0YK', 1, 27, 'Chanel Coco Noir Eau De', 'https://cdn.dummyjson.com/product-images/fragrances/chanel-coco-noir-eau-de/thumbnail.webp', '129.99', 7, '909.93', '4.55', 0, 1, '2025-11-03 16:35:35', '2025-11-03 16:35:55'),
(27, 2, 6, 'KI6KG2V50UEALESWVI', 1, 36, 'Apple', 'https://cdn.dummyjson.com/product-images/groceries/apple/thumbnail.webp', '1.99', 509, '1012.91', '5.06', 0, 1, '2025-11-03 16:35:58', '2025-11-03 16:35:58'),
(28, 2, 6, 'M3GRFCAYMB3PGTKTK5', 2, 68, 'Black Whisk', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/black-whisk/thumbnail.webp', '9.99', 101, '1008.99', '5.04', 0, 1, '2025-11-14 15:48:05', '2025-11-14 15:48:07');

-- --------------------------------------------------------

--
-- 表的结构 `fz_product`
--

CREATE TABLE `fz_product` (
  `id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL COMMENT '标题',
  `product_pic` varchar(255) DEFAULT NULL COMMENT '图片',
  `price` decimal(10,2) NOT NULL COMMENT '价格',
  `commission` decimal(10,2) NOT NULL COMMENT '佣金',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态 1-上架 0-下架',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品表';

--
-- 转存表中的数据 `fz_product`
--

INSERT INTO `fz_product` (`id`, `product_name`, `product_pic`, `price`, `commission`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops', 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg', '109.95', '3.03', 1, '2025-07-03 17:14:18', '2025-07-04 20:22:07'),
(2, 'Mens Casual Premium Slim Fit T-Shirts ', 'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg', '22.30', '6.34', 1, '2025-07-03 17:14:19', '2025-07-04 20:22:07'),
(3, 'Mens Cotton Jacket', 'https://fakestoreapi.com/img/71li-ujtlUL._AC_UX679_.jpg', '55.99', '3.58', 1, '2025-07-03 17:14:38', '2025-07-04 20:22:07'),
(4, 'Mens Casual Slim Fit', 'https://fakestoreapi.com/img/71YXzeOuslL._AC_UY879_.jpg', '15.99', '6.90', 1, '2025-07-03 17:14:40', '2025-07-04 20:22:07'),
(5, 'John Hardy Women\'s Legends Naga Gold & Silver Dragon Station Chain Bracelet', 'https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_QL65_ML3_.jpg', '695.00', '4.75', 1, '2025-07-03 17:14:41', '2025-07-04 20:22:07'),
(6, 'Solid Gold Petite Micropave ', 'https://fakestoreapi.com/img/61sbMiUnoGL._AC_UL640_QL65_ML3_.jpg', '168.00', '2.06', 1, '2025-07-03 17:14:42', '2025-07-04 20:22:07'),
(7, 'White Gold Plated Princess', 'https://fakestoreapi.com/img/71YAIFU48IL._AC_UL640_QL65_ML3_.jpg', '9.99', '4.02', 1, '2025-07-03 17:14:44', '2025-07-04 20:22:07'),
(8, 'Pierced Owl Rose Gold Plated Stainless Steel Double', 'https://fakestoreapi.com/img/51UDEzMJVpL._AC_UL640_QL65_ML3_.jpg', '10.99', '3.96', 1, '2025-07-03 17:14:45', '2025-07-04 20:22:07'),
(9, 'WD 2TB Elements Portable External Hard Drive - USB 3.0 ', 'https://fakestoreapi.com/img/61IBBVJvSDL._AC_SY879_.jpg', '64.00', '6.72', 1, '2025-07-03 17:14:47', '2025-07-04 20:22:07'),
(10, 'SanDisk SSD PLUS 1TB Internal SSD - SATA III 6 Gb/s', 'https://fakestoreapi.com/img/61U7T1koQqL._AC_SX679_.jpg', '109.00', '2.73', 1, '2025-07-03 17:14:49', '2025-07-04 20:22:07'),
(11, 'Silicon Power 256GB SSD 3D NAND A55 SLC Cache Performance Boost SATA III 2.5', 'https://fakestoreapi.com/img/71kWymZ+c+L._AC_SX679_.jpg', '109.00', '1.48', 1, '2025-07-03 17:14:50', '2025-07-04 20:22:07'),
(12, 'WD 4TB Gaming Drive Works with Playstation 4 Portable External Hard Drive', 'https://fakestoreapi.com/img/61mtL65D4cL._AC_SX679_.jpg', '114.00', '7.23', 1, '2025-07-03 17:14:51', '2025-07-04 20:22:07'),
(13, 'Acer SB220Q bi 21.5 inches Full HD (1920 x 1080) IPS Ultra-Thin', 'https://fakestoreapi.com/img/81QpkIctqPL._AC_SX679_.jpg', '599.00', '3.69', 1, '2025-07-03 17:14:53', '2025-07-04 20:22:07'),
(14, 'Samsung 49-Inch CHG90 144Hz Curved Gaming Monitor (LC49HG90DMNXZA) – Super Ultrawide Screen QLED ', 'https://fakestoreapi.com/img/81Zt42ioCgL._AC_SX679_.jpg', '999.99', '4.77', 1, '2025-07-03 17:14:54', '2025-07-04 20:22:07'),
(15, 'BIYLACLESEN Women\'s 3-in-1 Snowboard Jacket Winter Coats', 'https://fakestoreapi.com/img/51Y5NI-I5jL._AC_UX679_.jpg', '56.99', '2.78', 1, '2025-07-03 17:14:55', '2025-07-04 20:22:07'),
(16, 'Lock and Love Women\'s Removable Hooded Faux Leather Moto Biker Jacket', 'https://fakestoreapi.com/img/81XH0e8fefL._AC_UY879_.jpg', '29.95', '7.59', 1, '2025-07-03 17:14:57', '2025-07-04 20:22:07'),
(17, 'Rain Jacket Women Windbreaker Striped Climbing Raincoats', 'https://fakestoreapi.com/img/71HblAHs5xL._AC_UY879_-2.jpg', '39.99', '1.61', 1, '2025-07-03 17:15:00', '2025-07-04 20:22:07'),
(18, 'MBJ Women\'s Solid Short Sleeve Boat Neck V ', 'https://fakestoreapi.com/img/71z3kpMAYsL._AC_UY879_.jpg', '9.85', '2.28', 1, '2025-07-03 17:15:01', '2025-07-04 20:22:07'),
(19, 'Opna Women\'s Short Sleeve Moisture', 'https://fakestoreapi.com/img/51eg55uWmdL._AC_UX679_.jpg', '7.95', '5.57', 1, '2025-07-03 17:15:02', '2025-07-04 20:22:07'),
(20, 'DANVOUY Womens T Shirt Casual Cotton Short', 'https://fakestoreapi.com/img/61pHAEJ4NML._AC_UX679_.jpg', '12.99', '2.02', 1, '2025-07-03 17:15:03', '2025-07-04 20:22:07'),
(21, 'Essence Mascara Lash Princess', 'https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp', '9.99', '1.37', 1, '2025-07-03 17:18:14', '2025-07-04 20:22:07'),
(22, 'Eyeshadow Palette with Mirror', 'https://cdn.dummyjson.com/product-images/beauty/eyeshadow-palette-with-mirror/thumbnail.webp', '19.99', '8.78', 1, '2025-07-03 17:18:15', '2025-07-04 20:22:07'),
(23, 'Powder Canister', 'https://cdn.dummyjson.com/product-images/beauty/powder-canister/thumbnail.webp', '14.99', '2.81', 1, '2025-07-03 17:18:15', '2025-07-04 20:22:07'),
(24, 'Red Lipstick', 'https://cdn.dummyjson.com/product-images/beauty/red-lipstick/thumbnail.webp', '12.99', '4.70', 1, '2025-07-03 17:18:17', '2025-07-04 20:22:07'),
(25, 'Red Nail Polish', 'https://cdn.dummyjson.com/product-images/beauty/red-nail-polish/thumbnail.webp', '8.99', '5.06', 1, '2025-07-03 17:18:17', '2025-07-04 20:22:07'),
(26, 'Calvin Klein CK One', 'https://cdn.dummyjson.com/product-images/fragrances/calvin-klein-ck-one/thumbnail.webp', '49.99', '1.21', 1, '2025-07-03 17:18:18', '2025-07-04 20:22:07'),
(27, 'Chanel Coco Noir Eau De', 'https://cdn.dummyjson.com/product-images/fragrances/chanel-coco-noir-eau-de/thumbnail.webp', '129.99', '7.85', 1, '2025-07-03 17:18:19', '2025-07-04 20:22:07'),
(28, 'Dior J\'adore', 'https://cdn.dummyjson.com/product-images/fragrances/dior-j\'adore/thumbnail.webp', '89.99', '7.64', 1, '2025-07-03 17:18:21', '2025-07-04 20:22:07'),
(29, 'Dolce Shine Eau de', 'https://cdn.dummyjson.com/product-images/fragrances/dolce-shine-eau-de/thumbnail.webp', '69.99', '4.66', 1, '2025-07-03 17:18:22', '2025-07-04 20:22:07'),
(30, 'Gucci Bloom Eau de', 'https://cdn.dummyjson.com/product-images/fragrances/gucci-bloom-eau-de/thumbnail.webp', '79.99', '8.38', 1, '2025-07-03 17:18:23', '2025-07-04 20:22:07'),
(31, 'Annibale Colombo Bed', 'https://cdn.dummyjson.com/product-images/furniture/annibale-colombo-bed/thumbnail.webp', '1899.99', '8.92', 1, '2025-07-03 17:18:24', '2025-07-04 20:22:07'),
(32, 'Annibale Colombo Sofa', 'https://cdn.dummyjson.com/product-images/furniture/annibale-colombo-sofa/thumbnail.webp', '2499.99', '9.45', 1, '2025-07-03 17:18:25', '2025-07-04 20:22:07'),
(33, 'Bedside Table African Cherry', 'https://cdn.dummyjson.com/product-images/furniture/bedside-table-african-cherry/thumbnail.webp', '299.99', '1.50', 1, '2025-07-03 17:18:26', '2025-07-04 20:22:07'),
(34, 'Knoll Saarinen Executive Conference Chair', 'https://cdn.dummyjson.com/product-images/furniture/knoll-saarinen-executive-conference-chair/thumbnail.webp', '499.99', '5.16', 1, '2025-07-03 17:18:28', '2025-07-04 20:22:07'),
(35, 'Wooden Bathroom Sink With Mirror', 'https://cdn.dummyjson.com/product-images/furniture/wooden-bathroom-sink-with-mirror/thumbnail.webp', '799.99', '2.28', 1, '2025-07-03 17:18:29', '2025-07-04 20:22:07'),
(36, 'Apple', 'https://cdn.dummyjson.com/product-images/groceries/apple/thumbnail.webp', '1.99', '3.93', 1, '2025-07-03 17:18:30', '2025-07-04 20:22:07'),
(37, 'Beef Steak', 'https://cdn.dummyjson.com/product-images/groceries/beef-steak/thumbnail.webp', '12.99', '2.82', 1, '2025-07-03 17:18:32', '2025-07-04 20:22:07'),
(38, 'Cat Food', 'https://cdn.dummyjson.com/product-images/groceries/cat-food/thumbnail.webp', '8.99', '1.31', 1, '2025-07-03 17:18:33', '2025-07-04 20:22:07'),
(39, 'Chicken Meat', 'https://cdn.dummyjson.com/product-images/groceries/chicken-meat/thumbnail.webp', '9.99', '6.09', 1, '2025-07-03 17:18:34', '2025-07-04 20:22:07'),
(40, 'Cooking Oil', 'https://cdn.dummyjson.com/product-images/groceries/cooking-oil/thumbnail.webp', '4.99', '7.53', 1, '2025-07-03 17:18:35', '2025-07-04 20:22:07'),
(41, 'Cucumber', 'https://cdn.dummyjson.com/product-images/groceries/cucumber/thumbnail.webp', '1.49', '9.39', 1, '2025-07-03 17:18:36', '2025-07-04 20:22:07'),
(42, 'Dog Food', 'https://cdn.dummyjson.com/product-images/groceries/dog-food/thumbnail.webp', '10.99', '5.34', 1, '2025-07-03 17:18:37', '2025-07-04 20:22:07'),
(43, 'Fish Steak', 'https://cdn.dummyjson.com/product-images/groceries/fish-steak/thumbnail.webp', '14.99', '6.55', 1, '2025-07-03 17:18:40', '2025-07-04 20:22:07'),
(44, 'Green Bell Pepper', 'https://cdn.dummyjson.com/product-images/groceries/green-bell-pepper/thumbnail.webp', '1.29', '6.74', 1, '2025-07-03 17:18:41', '2025-07-04 20:22:07'),
(45, 'Green Chili Pepper', 'https://cdn.dummyjson.com/product-images/groceries/green-chili-pepper/thumbnail.webp', '0.99', '4.02', 1, '2025-07-03 17:18:42', '2025-07-04 20:22:07'),
(46, 'Honey Jar', 'https://cdn.dummyjson.com/product-images/groceries/honey-jar/thumbnail.webp', '6.99', '7.87', 1, '2025-07-03 17:18:42', '2025-07-04 20:22:07'),
(47, 'Ice Cream', 'https://cdn.dummyjson.com/product-images/groceries/ice-cream/thumbnail.webp', '5.49', '8.31', 1, '2025-07-03 17:18:43', '2025-07-04 20:22:07'),
(48, 'Juice', 'https://cdn.dummyjson.com/product-images/groceries/juice/thumbnail.webp', '3.99', '7.93', 1, '2025-07-03 17:18:45', '2025-07-04 20:22:07'),
(49, 'Kiwi', 'https://cdn.dummyjson.com/product-images/groceries/kiwi/thumbnail.webp', '2.49', '4.72', 1, '2025-07-03 17:18:46', '2025-07-04 20:22:07'),
(50, 'Lemon', 'https://cdn.dummyjson.com/product-images/groceries/lemon/thumbnail.webp', '0.79', '7.79', 1, '2025-07-03 17:18:48', '2025-07-04 20:22:07'),
(51, 'Mulberry', 'https://cdn.dummyjson.com/product-images/groceries/mulberry/thumbnail.webp', '4.99', '5.82', 1, '2025-07-03 17:18:49', '2025-07-04 20:22:07'),
(52, 'Nescafe Coffee', 'https://cdn.dummyjson.com/product-images/groceries/nescafe-coffee/thumbnail.webp', '7.99', '4.72', 1, '2025-07-03 17:18:50', '2025-07-04 20:22:07'),
(53, 'Potatoes', 'https://cdn.dummyjson.com/product-images/groceries/potatoes/thumbnail.webp', '2.29', '5.13', 1, '2025-07-03 17:18:51', '2025-07-04 20:22:07'),
(54, 'Protein Powder', 'https://cdn.dummyjson.com/product-images/groceries/protein-powder/thumbnail.webp', '19.99', '1.49', 1, '2025-07-03 17:18:51', '2025-07-04 20:22:07'),
(55, 'Red Onions', 'https://cdn.dummyjson.com/product-images/groceries/red-onions/thumbnail.webp', '1.99', '9.05', 1, '2025-07-03 17:18:52', '2025-07-04 20:22:07'),
(56, 'Rice', 'https://cdn.dummyjson.com/product-images/groceries/rice/thumbnail.webp', '5.99', '3.78', 1, '2025-07-03 17:18:53', '2025-07-04 20:22:07'),
(57, 'Soft Drinks', 'https://cdn.dummyjson.com/product-images/groceries/soft-drinks/thumbnail.webp', '1.99', '8.74', 1, '2025-07-03 17:18:54', '2025-07-04 20:22:07'),
(58, 'Strawberry', 'https://cdn.dummyjson.com/product-images/groceries/strawberry/thumbnail.webp', '3.99', '4.39', 1, '2025-07-03 17:18:55', '2025-07-04 20:22:07'),
(59, 'Tissue Paper Box', 'https://cdn.dummyjson.com/product-images/groceries/tissue-paper-box/thumbnail.webp', '2.49', '3.70', 1, '2025-07-03 17:18:55', '2025-07-04 20:22:07'),
(60, 'Water', 'https://cdn.dummyjson.com/product-images/groceries/water/thumbnail.webp', '0.99', '4.34', 1, '2025-07-03 17:18:58', '2025-07-04 20:22:07'),
(61, 'Decoration Swing', 'https://cdn.dummyjson.com/product-images/home-decoration/decoration-swing/thumbnail.webp', '59.99', '9.60', 1, '2025-07-03 17:18:59', '2025-07-04 20:22:07'),
(62, 'Family Tree Photo Frame', 'https://cdn.dummyjson.com/product-images/home-decoration/family-tree-photo-frame/thumbnail.webp', '29.99', '6.98', 1, '2025-07-03 17:19:00', '2025-07-04 20:22:07'),
(63, 'House Showpiece Plant', 'https://cdn.dummyjson.com/product-images/home-decoration/house-showpiece-plant/thumbnail.webp', '39.99', '5.11', 1, '2025-07-03 17:19:01', '2025-07-04 20:22:07'),
(64, 'Plant Pot', 'https://cdn.dummyjson.com/product-images/home-decoration/plant-pot/thumbnail.webp', '14.99', '3.60', 1, '2025-07-03 17:19:02', '2025-07-04 20:22:07'),
(65, 'Table Lamp', 'https://cdn.dummyjson.com/product-images/home-decoration/table-lamp/thumbnail.webp', '49.99', '1.66', 1, '2025-07-03 17:19:03', '2025-07-04 20:22:07'),
(66, 'Bamboo Spatula', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/bamboo-spatula/thumbnail.webp', '7.99', '5.52', 1, '2025-07-03 17:19:06', '2025-07-04 20:22:07'),
(67, 'Black Aluminium Cup', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/black-aluminium-cup/thumbnail.webp', '5.99', '3.63', 1, '2025-07-03 17:19:07', '2025-07-04 20:22:07'),
(68, 'Black Whisk', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/black-whisk/thumbnail.webp', '9.99', '9.56', 1, '2025-07-03 17:19:08', '2025-07-04 20:22:07'),
(69, 'Boxed Blender', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/boxed-blender/thumbnail.webp', '39.99', '8.94', 1, '2025-07-03 17:19:10', '2025-07-04 20:22:07'),
(70, 'Carbon Steel Wok', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/carbon-steel-wok/thumbnail.webp', '29.99', '5.99', 1, '2025-07-03 17:19:11', '2025-07-04 20:22:07'),
(71, 'Chopping Board', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/chopping-board/thumbnail.webp', '12.99', '2.16', 1, '2025-07-03 17:19:12', '2025-07-04 20:22:07'),
(72, 'Citrus Squeezer Yellow', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/citrus-squeezer-yellow/thumbnail.webp', '8.99', '9.83', 1, '2025-07-03 17:19:13', '2025-07-04 20:22:07'),
(73, 'Egg Slicer', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/egg-slicer/thumbnail.webp', '6.99', '5.66', 1, '2025-07-03 17:19:14', '2025-07-04 20:22:07'),
(74, 'Electric Stove', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/electric-stove/thumbnail.webp', '49.99', '6.82', 1, '2025-07-03 17:19:15', '2025-07-04 20:22:07'),
(75, 'Fine Mesh Strainer', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/fine-mesh-strainer/thumbnail.webp', '9.99', '7.12', 1, '2025-07-03 17:19:16', '2025-07-04 20:22:07'),
(76, 'Fork', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/fork/thumbnail.webp', '3.99', '5.13', 1, '2025-07-03 17:19:17', '2025-07-04 20:22:07'),
(77, 'Glass', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/glass/thumbnail.webp', '4.99', '3.30', 1, '2025-07-03 17:19:18', '2025-07-04 20:22:07'),
(78, 'Grater Black', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/grater-black/thumbnail.webp', '10.99', '9.12', 1, '2025-07-03 17:19:19', '2025-07-04 20:22:07'),
(79, 'Hand Blender', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/hand-blender/thumbnail.webp', '34.99', '7.67', 1, '2025-07-03 17:19:20', '2025-07-04 20:22:07'),
(80, 'Ice Cube Tray', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/ice-cube-tray/thumbnail.webp', '5.99', '1.02', 1, '2025-07-03 17:19:21', '2025-07-04 20:22:07'),
(81, 'Kitchen Sieve', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/kitchen-sieve/thumbnail.webp', '7.99', '8.10', 1, '2025-07-03 17:19:21', '2025-07-04 20:22:07'),
(82, 'Knife', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/knife/thumbnail.webp', '14.99', '9.42', 1, '2025-07-03 17:19:23', '2025-07-04 20:22:07'),
(83, 'Lunch Box', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/lunch-box/thumbnail.webp', '12.99', '3.82', 1, '2025-07-03 17:19:24', '2025-07-04 20:22:07'),
(84, 'Microwave Oven', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/microwave-oven/thumbnail.webp', '89.99', '7.84', 1, '2025-07-03 17:19:25', '2025-07-04 20:22:07'),
(85, 'Mug Tree Stand', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/mug-tree-stand/thumbnail.webp', '15.99', '8.72', 1, '2025-07-03 17:19:26', '2025-07-04 20:22:07'),
(86, 'Pan', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/pan/thumbnail.webp', '24.99', '1.08', 1, '2025-07-03 17:19:27', '2025-07-04 20:22:07'),
(87, 'Plate', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/plate/thumbnail.webp', '3.99', '5.24', 1, '2025-07-03 17:19:28', '2025-07-04 20:22:07'),
(88, 'Red Tongs', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/red-tongs/thumbnail.webp', '6.99', '3.94', 1, '2025-07-03 17:19:29', '2025-07-04 20:22:07'),
(89, 'Silver Pot With Glass Cap', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/silver-pot-with-glass-cap/thumbnail.webp', '39.99', '3.01', 1, '2025-07-03 17:19:30', '2025-07-04 20:22:07'),
(90, 'Slotted Turner', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/slotted-turner/thumbnail.webp', '8.99', '2.23', 1, '2025-07-03 17:19:30', '2025-07-04 20:22:07'),
(91, 'Spice Rack', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/spice-rack/thumbnail.webp', '19.99', '1.11', 1, '2025-07-03 17:19:31', '2025-07-04 20:22:07'),
(92, 'Spoon', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/spoon/thumbnail.webp', '4.99', '6.87', 1, '2025-07-03 17:19:32', '2025-07-04 20:22:07'),
(93, 'Tray', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/tray/thumbnail.webp', '16.99', '3.01', 1, '2025-07-03 17:19:32', '2025-07-04 20:22:07'),
(94, 'Wooden Rolling Pin', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/wooden-rolling-pin/thumbnail.webp', '11.99', '2.43', 1, '2025-07-03 17:19:34', '2025-07-04 20:22:07'),
(95, 'Yellow Peeler', 'https://cdn.dummyjson.com/product-images/kitchen-accessories/yellow-peeler/thumbnail.webp', '5.99', '2.14', 1, '2025-07-03 17:19:36', '2025-07-04 20:22:07'),
(96, 'Apple MacBook Pro 14 Inch Space Grey', 'https://cdn.dummyjson.com/product-images/laptops/apple-macbook-pro-14-inch-space-grey/thumbnail.webp', '1999.99', '2.40', 1, '2025-07-03 17:19:37', '2025-07-04 20:22:07'),
(97, 'Asus Zenbook Pro Dual Screen Laptop', 'https://cdn.dummyjson.com/product-images/laptops/asus-zenbook-pro-dual-screen-laptop/thumbnail.webp', '1799.99', '4.60', 1, '2025-07-03 17:19:38', '2025-07-04 20:22:07'),
(98, 'Huawei Matebook X Pro', 'https://cdn.dummyjson.com/product-images/laptops/huawei-matebook-x-pro/thumbnail.webp', '1399.99', '5.79', 1, '2025-07-03 17:19:39', '2025-07-04 20:22:07'),
(99, 'Lenovo Yoga 920', 'https://cdn.dummyjson.com/product-images/laptops/lenovo-yoga-920/thumbnail.webp', '1099.99', '5.16', 1, '2025-07-03 17:19:40', '2025-07-04 20:22:07'),
(100, 'New DELL XPS 13 9300 Laptop', 'https://cdn.dummyjson.com/product-images/laptops/new-dell-xps-13-9300-laptop/thumbnail.webp', '1499.99', '7.42', 1, '2025-07-03 17:19:41', '2025-07-04 20:22:07'),
(101, 'Blue & Black Check Shirt', 'https://cdn.dummyjson.com/product-images/mens-shirts/blue-&-black-check-shirt/thumbnail.webp', '29.99', '2.63', 1, '2025-07-03 17:19:42', '2025-07-04 20:22:07'),
(102, 'Gigabyte Aorus Men Tshirt', 'https://cdn.dummyjson.com/product-images/mens-shirts/gigabyte-aorus-men-tshirt/thumbnail.webp', '24.99', '7.90', 1, '2025-07-03 17:19:43', '2025-07-04 20:22:07'),
(103, 'Man Plaid Shirt', 'https://cdn.dummyjson.com/product-images/mens-shirts/man-plaid-shirt/thumbnail.webp', '34.99', '3.58', 1, '2025-07-03 17:19:44', '2025-07-04 20:22:07'),
(104, 'Man Short Sleeve Shirt', 'https://cdn.dummyjson.com/product-images/mens-shirts/man-short-sleeve-shirt/thumbnail.webp', '19.99', '2.23', 1, '2025-07-03 17:19:45', '2025-07-04 20:22:07'),
(105, 'Men Check Shirt', 'https://cdn.dummyjson.com/product-images/mens-shirts/men-check-shirt/thumbnail.webp', '27.99', '8.40', 1, '2025-07-03 17:19:46', '2025-07-04 20:22:07'),
(106, 'Nike Air Jordan 1 Red And Black', 'https://cdn.dummyjson.com/product-images/mens-shoes/nike-air-jordan-1-red-and-black/thumbnail.webp', '149.99', '7.32', 1, '2025-07-03 17:19:46', '2025-07-04 20:22:07'),
(107, 'Nike Baseball Cleats', 'https://cdn.dummyjson.com/product-images/mens-shoes/nike-baseball-cleats/thumbnail.webp', '79.99', '1.38', 1, '2025-07-03 17:19:47', '2025-07-04 20:22:07'),
(108, 'Puma Future Rider Trainers', 'https://cdn.dummyjson.com/product-images/mens-shoes/puma-future-rider-trainers/thumbnail.webp', '89.99', '1.93', 1, '2025-07-03 17:19:52', '2025-07-04 20:22:07'),
(109, 'Sports Sneakers Off White & Red', 'https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-&-red/thumbnail.webp', '119.99', '4.52', 1, '2025-07-03 17:19:53', '2025-07-04 20:22:07'),
(110, 'Sports Sneakers Off White Red', 'https://cdn.dummyjson.com/product-images/mens-shoes/sports-sneakers-off-white-red/thumbnail.webp', '109.99', '6.82', 1, '2025-07-03 17:19:56', '2025-07-04 20:22:07'),
(111, 'Brown Leather Belt Watch', 'https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/thumbnail.webp', '89.99', '1.56', 1, '2025-07-03 17:19:57', '2025-07-04 20:22:07'),
(112, 'Longines Master Collection', 'https://cdn.dummyjson.com/product-images/mens-watches/longines-master-collection/thumbnail.webp', '1499.99', '4.30', 1, '2025-07-03 17:19:58', '2025-07-04 20:22:07'),
(113, 'Rolex Cellini Date Black Dial', 'https://cdn.dummyjson.com/product-images/mens-watches/rolex-cellini-date-black-dial/thumbnail.webp', '8999.99', '6.85', 1, '2025-07-03 17:19:59', '2025-07-04 20:22:07'),
(114, 'Rolex Cellini Moonphase', 'https://cdn.dummyjson.com/product-images/mens-watches/rolex-cellini-moonphase/thumbnail.webp', '12999.99', '2.34', 1, '2025-07-03 17:20:00', '2025-07-04 20:22:07'),
(115, 'Rolex Datejust', 'https://cdn.dummyjson.com/product-images/mens-watches/rolex-datejust/thumbnail.webp', '10999.99', '8.15', 1, '2025-07-03 17:20:01', '2025-07-04 20:22:07'),
(116, 'Rolex Submariner Watch', 'https://cdn.dummyjson.com/product-images/mens-watches/rolex-submariner-watch/thumbnail.webp', '13999.99', '5.74', 1, '2025-07-03 17:20:02', '2025-07-04 20:22:07'),
(117, 'Amazon Echo Plus', 'https://cdn.dummyjson.com/product-images/mobile-accessories/amazon-echo-plus/thumbnail.webp', '99.99', '3.26', 1, '2025-07-03 17:20:03', '2025-07-04 20:22:07'),
(118, 'Apple Airpods', 'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods/thumbnail.webp', '129.99', '7.09', 1, '2025-07-03 17:20:05', '2025-07-04 20:22:07'),
(119, 'Apple AirPods Max Silver', 'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods-max-silver/thumbnail.webp', '549.99', '6.64', 1, '2025-07-03 17:20:06', '2025-07-04 20:22:07'),
(120, 'Apple Airpower Wireless Charger', 'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpower-wireless-charger/thumbnail.webp', '79.99', '1.92', 1, '2025-07-03 17:20:08', '2025-07-04 20:22:07'),
(121, 'Apple HomePod Mini Cosmic Grey', 'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-homepod-mini-cosmic-grey/thumbnail.webp', '99.99', '6.71', 1, '2025-07-03 17:20:08', '2025-07-04 20:22:07'),
(122, 'Apple iPhone Charger', 'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-iphone-charger/thumbnail.webp', '19.99', '8.76', 1, '2025-07-03 17:20:09', '2025-07-04 20:22:07'),
(123, 'Apple MagSafe Battery Pack', 'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-magsafe-battery-pack/thumbnail.webp', '99.99', '4.69', 1, '2025-07-03 17:20:10', '2025-07-04 20:22:07'),
(124, 'Apple Watch Series 4 Gold', 'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-watch-series-4-gold/thumbnail.webp', '349.99', '5.16', 1, '2025-07-03 17:20:11', '2025-07-04 20:22:07'),
(125, 'Beats Flex Wireless Earphones', 'https://cdn.dummyjson.com/product-images/mobile-accessories/beats-flex-wireless-earphones/thumbnail.webp', '49.99', '1.72', 1, '2025-07-03 17:20:12', '2025-07-04 20:22:07'),
(126, 'iPhone 12 Silicone Case with MagSafe Plum', 'https://cdn.dummyjson.com/product-images/mobile-accessories/iphone-12-silicone-case-with-magsafe-plum/thumbnail.webp', '29.99', '1.14', 1, '2025-07-03 17:20:13', '2025-07-04 20:22:07'),
(127, 'Monopod', 'https://cdn.dummyjson.com/product-images/mobile-accessories/monopod/thumbnail.webp', '19.99', '8.55', 1, '2025-07-03 17:20:16', '2025-07-04 20:22:07'),
(128, 'Selfie Lamp with iPhone', 'https://cdn.dummyjson.com/product-images/mobile-accessories/selfie-lamp-with-iphone/thumbnail.webp', '14.99', '2.30', 1, '2025-07-03 17:20:17', '2025-07-04 20:22:07'),
(129, 'Selfie Stick Monopod', 'https://cdn.dummyjson.com/product-images/mobile-accessories/selfie-stick-monopod/thumbnail.webp', '12.99', '2.87', 1, '2025-07-03 17:20:18', '2025-07-04 20:22:07'),
(130, 'TV Studio Camera Pedestal', 'https://cdn.dummyjson.com/product-images/mobile-accessories/tv-studio-camera-pedestal/thumbnail.webp', '499.99', '6.43', 1, '2025-07-03 17:20:19', '2025-07-04 20:22:07'),
(131, 'Generic Motorcycle', 'https://cdn.dummyjson.com/product-images/motorcycle/generic-motorcycle/thumbnail.webp', '3999.99', '4.56', 1, '2025-07-03 17:20:20', '2025-07-04 20:22:07'),
(132, 'Kawasaki Z800', 'https://cdn.dummyjson.com/product-images/motorcycle/kawasaki-z800/thumbnail.webp', '8999.99', '2.51', 1, '2025-07-03 17:20:22', '2025-07-04 20:22:07'),
(133, 'MotoGP CI.H1', 'https://cdn.dummyjson.com/product-images/motorcycle/motogp-ci.h1/thumbnail.webp', '14999.99', '6.89', 1, '2025-07-03 17:20:23', '2025-07-04 20:22:07'),
(134, 'Scooter Motorcycle', 'https://cdn.dummyjson.com/product-images/motorcycle/scooter-motorcycle/thumbnail.webp', '2999.99', '7.89', 1, '2025-07-03 17:20:24', '2025-07-04 20:22:07'),
(135, 'Sportbike Motorcycle', 'https://cdn.dummyjson.com/product-images/motorcycle/sportbike-motorcycle/thumbnail.webp', '7499.99', '8.78', 1, '2025-07-03 17:20:25', '2025-07-04 20:22:07'),
(136, 'Attitude Super Leaves Hand Soap', 'https://cdn.dummyjson.com/product-images/skin-care/attitude-super-leaves-hand-soap/thumbnail.webp', '8.99', '1.23', 1, '2025-07-03 17:20:26', '2025-07-04 20:22:07'),
(137, 'Olay Ultra Moisture Shea Butter Body Wash', 'https://cdn.dummyjson.com/product-images/skin-care/olay-ultra-moisture-shea-butter-body-wash/thumbnail.webp', '12.99', '5.82', 1, '2025-07-03 17:20:27', '2025-07-04 20:22:07'),
(138, 'Vaseline Men Body and Face Lotion', 'https://cdn.dummyjson.com/product-images/skin-care/vaseline-men-body-and-face-lotion/thumbnail.webp', '9.99', '6.41', 1, '2025-07-03 17:20:28', '2025-07-04 20:22:07'),
(139, 'iPhone 5s', 'https://cdn.dummyjson.com/product-images/smartphones/iphone-5s/thumbnail.webp', '199.99', '4.58', 1, '2025-07-03 17:20:29', '2025-07-04 20:22:07'),
(140, 'iPhone 6', 'https://cdn.dummyjson.com/product-images/smartphones/iphone-6/thumbnail.webp', '299.99', '2.69', 1, '2025-07-03 17:20:29', '2025-07-04 20:22:07'),
(141, 'iPhone 13 Pro', 'https://cdn.dummyjson.com/product-images/smartphones/iphone-13-pro/thumbnail.webp', '1099.99', '7.71', 1, '2025-07-03 17:20:30', '2025-07-04 20:22:07'),
(142, 'iPhone X', 'https://cdn.dummyjson.com/product-images/smartphones/iphone-x/thumbnail.webp', '899.99', '2.49', 1, '2025-07-03 17:20:36', '2025-07-04 20:22:07'),
(143, 'Oppo A57', 'https://cdn.dummyjson.com/product-images/smartphones/oppo-a57/thumbnail.webp', '249.99', '6.31', 1, '2025-07-03 17:20:36', '2025-07-04 20:22:07'),
(144, 'Oppo F19 Pro Plus', 'https://cdn.dummyjson.com/product-images/smartphones/oppo-f19-pro-plus/thumbnail.webp', '399.99', '5.07', 1, '2025-07-03 17:20:37', '2025-07-04 20:22:07'),
(145, 'Oppo K1', 'https://cdn.dummyjson.com/product-images/smartphones/oppo-k1/thumbnail.webp', '299.99', '5.41', 1, '2025-07-03 17:20:38', '2025-07-04 20:22:07'),
(146, 'Realme C35', 'https://cdn.dummyjson.com/product-images/smartphones/realme-c35/thumbnail.webp', '149.99', '1.85', 1, '2025-07-03 17:20:39', '2025-07-04 20:22:07'),
(147, 'Realme X', 'https://cdn.dummyjson.com/product-images/smartphones/realme-x/thumbnail.webp', '299.99', '1.00', 1, '2025-07-03 17:20:41', '2025-07-04 20:22:07'),
(148, 'Realme XT', 'https://cdn.dummyjson.com/product-images/smartphones/realme-xt/thumbnail.webp', '349.99', '7.48', 1, '2025-07-03 17:20:41', '2025-07-04 20:22:07'),
(149, 'Samsung Galaxy S7', 'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s7/thumbnail.webp', '299.99', '6.38', 1, '2025-07-03 17:20:42', '2025-07-04 20:22:07'),
(150, 'Samsung Galaxy S8', 'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s8/thumbnail.webp', '499.99', '8.46', 1, '2025-07-03 17:20:43', '2025-07-04 20:22:07'),
(151, 'Samsung Galaxy S10', 'https://cdn.dummyjson.com/product-images/smartphones/samsung-galaxy-s10/thumbnail.webp', '699.99', '4.15', 1, '2025-07-03 17:20:44', '2025-07-04 20:22:07'),
(152, 'Vivo S1', 'https://cdn.dummyjson.com/product-images/smartphones/vivo-s1/thumbnail.webp', '249.99', '3.39', 1, '2025-07-03 17:20:44', '2025-07-04 20:22:07'),
(153, 'Vivo V9', 'https://cdn.dummyjson.com/product-images/smartphones/vivo-v9/thumbnail.webp', '299.99', '3.50', 1, '2025-07-03 17:20:46', '2025-07-04 20:22:07'),
(154, 'Vivo X21', 'https://cdn.dummyjson.com/product-images/smartphones/vivo-x21/thumbnail.webp', '499.99', '6.32', 1, '2025-07-03 17:20:47', '2025-07-04 20:22:07'),
(155, 'American Football', 'https://cdn.dummyjson.com/product-images/sports-accessories/american-football/thumbnail.webp', '19.99', '2.12', 1, '2025-07-03 17:20:48', '2025-07-04 20:22:07'),
(156, 'Baseball Ball', 'https://cdn.dummyjson.com/product-images/sports-accessories/baseball-ball/thumbnail.webp', '8.99', '8.64', 1, '2025-07-03 17:20:48', '2025-07-04 20:22:07'),
(157, 'Baseball Glove', 'https://cdn.dummyjson.com/product-images/sports-accessories/baseball-glove/thumbnail.webp', '24.99', '8.81', 1, '2025-07-03 17:20:52', '2025-07-04 20:22:07'),
(158, 'Basketball', 'https://cdn.dummyjson.com/product-images/sports-accessories/basketball/thumbnail.webp', '14.99', '8.16', 1, '2025-07-03 17:20:53', '2025-07-04 20:22:07'),
(159, 'Basketball Rim', 'https://cdn.dummyjson.com/product-images/sports-accessories/basketball-rim/thumbnail.webp', '39.99', '4.34', 1, '2025-07-03 17:20:55', '2025-07-04 20:22:07'),
(160, 'Cricket Ball', 'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-ball/thumbnail.webp', '12.99', '5.25', 1, '2025-07-03 17:20:55', '2025-07-04 20:22:07'),
(161, 'Cricket Bat', 'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-bat/thumbnail.webp', '29.99', '3.23', 1, '2025-07-03 17:20:59', '2025-07-04 20:22:07'),
(162, 'Cricket Helmet', 'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-helmet/thumbnail.webp', '44.99', '8.39', 1, '2025-07-03 17:21:00', '2025-07-04 20:22:07'),
(163, 'Cricket Wicket', 'https://cdn.dummyjson.com/product-images/sports-accessories/cricket-wicket/thumbnail.webp', '29.99', '4.28', 1, '2025-07-03 17:21:03', '2025-07-04 20:22:07'),
(164, 'Feather Shuttlecock', 'https://cdn.dummyjson.com/product-images/sports-accessories/feather-shuttlecock/thumbnail.webp', '5.99', '4.23', 1, '2025-07-03 17:21:04', '2025-07-04 20:22:07'),
(165, 'Football', 'https://cdn.dummyjson.com/product-images/sports-accessories/football/thumbnail.webp', '17.99', '7.30', 1, '2025-07-03 17:21:05', '2025-07-04 20:22:07'),
(166, 'Golf Ball', 'https://cdn.dummyjson.com/product-images/sports-accessories/golf-ball/thumbnail.webp', '9.99', '4.81', 1, '2025-07-03 17:21:06', '2025-07-04 20:22:07'),
(167, 'Iron Golf', 'https://cdn.dummyjson.com/product-images/sports-accessories/iron-golf/thumbnail.webp', '49.99', '1.16', 1, '2025-07-03 17:21:07', '2025-07-04 20:22:07'),
(168, 'Metal Baseball Bat', 'https://cdn.dummyjson.com/product-images/sports-accessories/metal-baseball-bat/thumbnail.webp', '29.99', '8.38', 1, '2025-07-03 17:21:08', '2025-07-04 20:22:07'),
(169, 'Tennis Ball', 'https://cdn.dummyjson.com/product-images/sports-accessories/tennis-ball/thumbnail.webp', '6.99', '1.39', 1, '2025-07-03 17:21:10', '2025-07-04 20:22:07'),
(170, 'Tennis Racket', 'https://cdn.dummyjson.com/product-images/sports-accessories/tennis-racket/thumbnail.webp', '49.99', '7.83', 1, '2025-07-03 17:21:11', '2025-07-04 20:22:07'),
(171, 'Volleyball', 'https://cdn.dummyjson.com/product-images/sports-accessories/volleyball/thumbnail.webp', '11.99', '6.96', 1, '2025-07-03 17:21:11', '2025-07-04 20:22:07'),
(172, 'Black Sun Glasses', 'https://cdn.dummyjson.com/product-images/sunglasses/black-sun-glasses/thumbnail.webp', '29.99', '1.34', 1, '2025-07-03 17:21:12', '2025-07-04 20:22:07'),
(173, 'Classic Sun Glasses', 'https://cdn.dummyjson.com/product-images/sunglasses/classic-sun-glasses/thumbnail.webp', '24.99', '2.81', 1, '2025-07-03 17:21:15', '2025-07-04 20:22:07'),
(174, 'Green and Black Glasses', 'https://cdn.dummyjson.com/product-images/sunglasses/green-and-black-glasses/thumbnail.webp', '34.99', '9.02', 1, '2025-07-03 17:21:16', '2025-07-04 20:22:07'),
(175, 'Party Glasses', 'https://cdn.dummyjson.com/product-images/sunglasses/party-glasses/thumbnail.webp', '19.99', '8.69', 1, '2025-07-03 17:21:16', '2025-07-04 20:22:07'),
(176, 'Sunglasses', 'https://cdn.dummyjson.com/product-images/sunglasses/sunglasses/thumbnail.webp', '22.99', '6.36', 1, '2025-07-03 17:21:17', '2025-07-04 20:22:07'),
(177, 'iPad Mini 2021 Starlight', 'https://cdn.dummyjson.com/product-images/tablets/ipad-mini-2021-starlight/thumbnail.webp', '499.99', '4.74', 1, '2025-07-03 17:21:18', '2025-07-04 20:22:07'),
(178, 'Samsung Galaxy Tab S8 Plus Grey', 'https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-s8-plus-grey/thumbnail.webp', '599.99', '3.62', 1, '2025-07-03 17:21:19', '2025-07-04 20:22:07'),
(179, 'Samsung Galaxy Tab White', 'https://cdn.dummyjson.com/product-images/tablets/samsung-galaxy-tab-white/thumbnail.webp', '349.99', '2.88', 1, '2025-07-03 17:21:21', '2025-07-04 20:22:07'),
(180, 'Blue Frock', 'https://cdn.dummyjson.com/product-images/tops/blue-frock/thumbnail.webp', '29.99', '2.55', 1, '2025-07-03 17:21:22', '2025-07-04 20:22:07'),
(181, 'Girl Summer Dress', 'https://cdn.dummyjson.com/product-images/tops/girl-summer-dress/thumbnail.webp', '19.99', '3.09', 1, '2025-07-03 17:21:23', '2025-07-04 20:22:07'),
(182, 'Gray Dress', 'https://cdn.dummyjson.com/product-images/tops/gray-dress/thumbnail.webp', '34.99', '6.80', 1, '2025-07-03 17:21:24', '2025-07-04 20:22:07'),
(183, 'Short Frock', 'https://cdn.dummyjson.com/product-images/tops/short-frock/thumbnail.webp', '24.99', '5.73', 1, '2025-07-03 17:21:24', '2025-07-04 20:22:07'),
(184, 'Tartan Dress', 'https://cdn.dummyjson.com/product-images/tops/tartan-dress/thumbnail.webp', '39.99', '7.25', 1, '2025-07-03 17:21:26', '2025-07-04 20:22:07'),
(185, '300 Touring', 'https://cdn.dummyjson.com/product-images/vehicle/300-touring/thumbnail.webp', '28999.99', '9.05', 1, '2025-07-03 17:21:28', '2025-07-04 20:22:07'),
(186, 'Charger SXT RWD', 'https://cdn.dummyjson.com/product-images/vehicle/charger-sxt-rwd/thumbnail.webp', '32999.99', '4.50', 1, '2025-07-03 17:21:29', '2025-07-04 20:22:07'),
(187, 'Dodge Hornet GT Plus', 'https://cdn.dummyjson.com/product-images/vehicle/dodge-hornet-gt-plus/thumbnail.webp', '24999.99', '3.38', 1, '2025-07-03 17:21:30', '2025-07-04 20:22:07'),
(188, 'Durango SXT RWD', 'https://cdn.dummyjson.com/product-images/vehicle/durango-sxt-rwd/thumbnail.webp', '36999.99', '2.37', 1, '2025-07-03 17:21:31', '2025-07-04 20:22:07'),
(189, 'Pacifica Touring', 'https://cdn.dummyjson.com/product-images/vehicle/pacifica-touring/thumbnail.webp', '31999.99', '9.71', 1, '2025-07-03 17:21:31', '2025-07-04 20:22:07'),
(190, 'Blue Women\'s Handbag', 'https://cdn.dummyjson.com/product-images/womens-bags/blue-women\'s-handbag/thumbnail.webp', '49.99', '4.45', 1, '2025-07-03 17:21:32', '2025-07-04 20:22:07'),
(191, 'Heshe Women\'s Leather Bag', 'https://cdn.dummyjson.com/product-images/womens-bags/heshe-women\'s-leather-bag/thumbnail.webp', '129.99', '1.10', 1, '2025-07-03 17:21:34', '2025-07-04 20:22:07'),
(192, 'Prada Women Bag', 'https://cdn.dummyjson.com/product-images/womens-bags/prada-women-bag/thumbnail.webp', '599.99', '9.17', 1, '2025-07-03 17:21:35', '2025-07-04 20:22:07'),
(193, 'White Faux Leather Backpack', 'https://cdn.dummyjson.com/product-images/womens-bags/white-faux-leather-backpack/thumbnail.webp', '39.99', '5.56', 1, '2025-07-03 17:21:35', '2025-07-04 20:22:07'),
(194, 'Women Handbag Black', 'https://cdn.dummyjson.com/product-images/womens-bags/women-handbag-black/thumbnail.webp', '59.99', '8.29', 1, '2025-07-03 17:21:37', '2025-07-04 20:22:07'),
(195, 'Black Women\'s Gown', 'https://cdn.dummyjson.com/product-images/womens-dresses/black-women\'s-gown/thumbnail.webp', '129.99', '5.78', 1, '2025-07-03 17:21:38', '2025-07-04 20:22:07'),
(196, 'Corset Leather With Skirt', 'https://cdn.dummyjson.com/product-images/womens-dresses/corset-leather-with-skirt/thumbnail.webp', '89.99', '3.02', 1, '2025-07-03 17:21:38', '2025-07-04 20:22:07'),
(197, 'Corset With Black Skirt', 'https://cdn.dummyjson.com/product-images/womens-dresses/corset-with-black-skirt/thumbnail.webp', '79.99', '5.78', 1, '2025-07-03 17:21:39', '2025-07-04 20:22:07'),
(198, 'Dress Pea', 'https://cdn.dummyjson.com/product-images/womens-dresses/dress-pea/thumbnail.webp', '49.99', '9.82', 1, '2025-07-03 17:21:40', '2025-07-04 20:22:07'),
(199, 'Marni Red & Black Suit', 'https://cdn.dummyjson.com/product-images/womens-dresses/marni-red-&-black-suit/thumbnail.webp', '179.99', '3.78', 1, '2025-07-03 17:21:41', '2025-07-04 20:22:07'),
(200, 'Green Crystal Earring', 'https://cdn.dummyjson.com/product-images/womens-jewellery/green-crystal-earring/thumbnail.webp', '29.99', '6.42', 1, '2025-07-03 17:21:41', '2025-07-04 20:22:07'),
(201, 'Green Oval Earring', 'https://cdn.dummyjson.com/product-images/womens-jewellery/green-oval-earring/thumbnail.webp', '24.99', '1.77', 1, '2025-07-03 17:21:42', '2025-07-04 20:22:07'),
(202, 'Tropical Earring', 'https://cdn.dummyjson.com/product-images/womens-jewellery/tropical-earring/thumbnail.webp', '19.99', '6.58', 1, '2025-07-03 17:21:43', '2025-07-04 20:22:07'),
(203, 'Black & Brown Slipper', 'https://cdn.dummyjson.com/product-images/womens-shoes/black-&-brown-slipper/thumbnail.webp', '19.99', '8.61', 1, '2025-07-03 17:21:46', '2025-07-04 20:22:07'),
(204, 'Calvin Klein Heel Shoes', 'https://cdn.dummyjson.com/product-images/womens-shoes/calvin-klein-heel-shoes/thumbnail.webp', '79.99', '4.31', 1, '2025-07-03 17:21:47', '2025-07-04 20:22:07'),
(205, 'Golden Shoes Woman', 'https://cdn.dummyjson.com/product-images/womens-shoes/golden-shoes-woman/thumbnail.webp', '49.99', '3.72', 1, '2025-07-03 17:21:47', '2025-07-04 20:22:07'),
(206, 'Pampi Shoes', 'https://cdn.dummyjson.com/product-images/womens-shoes/pampi-shoes/thumbnail.webp', '29.99', '4.65', 1, '2025-07-03 17:21:48', '2025-07-04 20:22:07'),
(207, 'Red Shoes', 'https://cdn.dummyjson.com/product-images/womens-shoes/red-shoes/thumbnail.webp', '34.99', '2.10', 1, '2025-07-03 17:21:49', '2025-07-04 20:22:07'),
(208, 'IWC Ingenieur Automatic Steel', 'https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/thumbnail.webp', '4999.99', '4.54', 1, '2025-07-03 17:21:49', '2025-07-04 20:22:07'),
(209, 'Rolex Cellini Moonphase', 'https://cdn.dummyjson.com/product-images/womens-watches/rolex-cellini-moonphase/thumbnail.webp', '15999.99', '6.41', 1, '2025-07-03 17:21:50', '2025-07-04 20:22:07'),
(210, 'Rolex Datejust Women', 'https://cdn.dummyjson.com/product-images/womens-watches/rolex-datejust-women/thumbnail.webp', '10999.99', '8.41', 1, '2025-07-03 17:21:51', '2025-07-04 20:22:07'),
(211, 'Watch Gold for Women', 'https://cdn.dummyjson.com/product-images/womens-watches/watch-gold-for-women/thumbnail.webp', '799.99', '3.84', 1, '2025-07-03 17:21:54', '2025-07-04 20:22:07'),
(212, 'Women\'s Wrist Watch', '/uploads/2025/07/04/1751643033065_20936.jpg', '129.99', '1.96', 0, '2025-07-03 17:21:55', '2025-07-04 20:22:07');

-- --------------------------------------------------------

--
-- 表的结构 `fz_recharge`
--

CREATE TABLE `fz_recharge` (
  `id` int(10) UNSIGNED NOT NULL COMMENT '主键',
  `admin_id` int(11) DEFAULT NULL COMMENT '管理员ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `wallet_id` int(11) NOT NULL COMMENT '钱包ID',
  `network` varchar(32) NOT NULL COMMENT '充值网络',
  `coin` varchar(32) NOT NULL COMMENT '币种',
  `send_address` varchar(128) NOT NULL COMMENT '发送人地址',
  `to_address` varchar(128) NOT NULL COMMENT '收款地址',
  `amount` decimal(18,8) NOT NULL COMMENT '充值金额',
  `tx_hash` varchar(255) DEFAULT NULL COMMENT '交易哈希',
  `status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '状态 0-待审核 1-成功 2-失败',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='充值记录表';

--
-- 转存表中的数据 `fz_recharge`
--

INSERT INTO `fz_recharge` (`id`, `admin_id`, `user_id`, `wallet_id`, `network`, `coin`, `send_address`, `to_address`, `amount`, `tx_hash`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, 1, 'TRON', 'USDT', 'TTQUWqnSbvPWx3tqGykwb3BxAPbhbt93Pu', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '400.00000000', '4995cdaf32818451e8c3e58c75ecec363b1210746476e596e113450317504654', 1, '2025-07-12 22:16:05', '2025-07-12 22:16:05'),
(2, NULL, 1, 1, 'TRON', 'USDT', 'TQDbiGM9qwnZuHyAkrqYQop1AbQc25QYtr', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '4348.50000000', '93e76f20b32602c3c3373ba255f05b1c96bc6b746ac51e584623e9a21201efae', 1, '2025-07-12 22:42:20', '2025-07-12 22:42:20'),
(3, NULL, 1, 1, 'TRON', 'USDT', 'TBVixL8PHKu5rXCvf1y8wDLysGGHhzq5gn', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '396.00000000', 'cc5939b0150f0e3492ef0f835e9969c1e6b0acf7a9f8915531d817bf95561d2b', 1, '2025-07-12 22:42:20', '2025-07-12 22:42:20'),
(4, NULL, 1, 1, 'TRON', 'USDT', 'TPHD6US2S2jJFCZxVSPQjBxDSxMkdwj9cm', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '1465.00000000', '1fd974d76b58d5b64a24a79a5fe4755ec509bd88be56a18ad4483e6aed18beb0', 1, '2025-07-12 22:53:49', '2025-07-12 22:53:49'),
(5, NULL, 1, 1, 'TRON', 'USDT', 'TQYeQREmZaTyJfJq3LPdwASjKVuQPQcAFh', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '109.00000000', 'd2ad3b1dbc85aaa80f0c34bc313688468c48c4e45661f91065edad7f96d6c6c3', 1, '2025-07-12 22:53:49', '2025-07-12 22:53:49'),
(6, NULL, 1, 1, 'TRON', 'USDT', 'TA7L8s2pF3ybaqLtiu7MDcqek5D16vBHZf', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '1499.00000000', '74d0174c108c8c9e9b536879301d477ca19d8be0103069d8880ea18369b18bbc', 1, '2025-07-12 23:11:55', '2025-07-12 23:11:55'),
(7, NULL, 1, 1, 'TRON', 'USDT', 'TLizTck37S32XqVSiukMHuT4322tgo3TTL', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '91.06000000', '5aabca234a948c04db6998c81bc3e6a8214e434b5a2cd0f12d16d88870542303', 1, '2025-07-12 23:15:32', '2025-07-12 23:15:32'),
(8, NULL, 1, 1, 'TRON', 'USDT', 'TCUJ4ZE8tLE5cwtng2CSJEWW2ZfQKNvLiY', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '99.51000000', 'c61ff0583156da13248118108f87fffe068d1448589e1dc223433e1839b57ae8', 1, '2025-07-13 00:16:13', '2025-07-13 00:16:13'),
(9, NULL, 1, 1, 'TRON', 'USDT', 'TXofRWVG9gMH4qLVSAzJZfKyhW8gmc929Y', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '10.00000000', '643b854c38c28daa250b816c836bf8aad218041a44643ed07777109ef395adc8', 1, '2025-07-13 00:41:16', '2025-07-13 00:41:16'),
(10, NULL, 1, 1, 'TRON', 'USDT', 'TH49mraKXtQ7voMnerWodwrN75VdLy1azr', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '41.23000000', '59c5fc4e6fea9c97dcd7c6ae794a43fcab9b89af01454789147a67db6c407ec7', 1, '2025-07-13 00:41:16', '2025-07-13 00:41:16'),
(11, NULL, 1, 1, 'TRON', 'USDT', 'TUMXVuxtugafqPQakySAzY9pftC58BvqyF', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '98.00000000', '5e456d46d71dd01d002250cc593e5bd755dc71bc86f3d591608f54c3a397bce5', 1, '2025-07-13 01:04:48', '2025-07-13 01:04:48'),
(12, NULL, 1, 1, 'TRON', 'USDT', 'THZypEHeyH4BLdmufjnvUnq4VX6j6A2W6N', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '565.00000000', '84a38dd20828263439e5df208d10950cb79dd3d6c1f82224d45da7eae300c703', 1, '2025-07-13 01:04:48', '2025-07-13 01:04:48'),
(13, NULL, 1, 1, 'TRON', 'USDT', 'TXKY5KihYUT4abEesSki55voRogj43JMAA', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '42.00000000', 'a619c28c15faddb18f266912b8674ac142b363e7da7e2bbb6c0d9cdf72e1bae9', 1, '2025-07-13 04:02:24', '2025-07-13 04:02:24'),
(14, NULL, 1, 1, 'TRON', 'USDT', 'TTgq2eMxpn6vg3ZJDhKTYMY7QjSUzHGRsV', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '1096.00000000', '9c9b981187e1fd8167ab15c3e98e2dd15a7860330b82930bc464557e49b064c4', 1, '2025-07-13 04:02:24', '2025-07-13 04:02:24'),
(15, NULL, 1, 1, 'TRON', 'USDT', 'TRTFzP3YhrPztbPytCmcH6Ci72KeNpzTmS', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '116.00000000', '73c6509fb19a52b699b21bcc83382c877ba5f1caeb29957ed7e83d208d9a1b2b', 1, '2025-07-13 04:06:05', '2025-07-13 04:06:05'),
(16, NULL, 1, 1, 'TRON', 'USDT', 'TLAYrjnPzVaVZNuSAugq9YfLcZpv21SqnH', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '236.13200000', 'd09e44a8eef2819912611c1f5d3e121dead6176b18b656266948bb0bcadf205d', 1, '2025-07-14 00:40:17', '2025-07-14 00:40:17'),
(17, NULL, 1, 1, 'TRON', 'USDT', 'TVmtCuFLrtDRLj6ox1g8MPR9PWHR93kRa9', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '25000.00000000', '2c7136766a219ce92f85f5d095705a4ca405ee014471e38985114645150946a0', 1, '2025-07-14 00:42:03', '2025-07-14 00:42:03'),
(18, NULL, 1, 1, 'TRON', 'USDT', 'THbS3qDsijdW3oqXXRBHUWxijxvw9keGQs', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '27.57000000', 'cd9dc3eda47ddff9f96c6bf9e5dc531e67c9f68874262ae0f3355ce7e35e9d72', 1, '2025-07-14 00:45:39', '2025-07-14 00:45:39'),
(19, NULL, 1, 1, 'TRON', 'USDT', 'TDbHy19vmMTLAZvaPHQXLMpaXnxXBSfN7S', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '1999.00000000', '313394749f37461606f045caff0edcce5b1e33fdafe5f017b5d2b05fc59a28f9', 1, '2025-07-14 00:57:35', '2025-07-14 00:57:35'),
(20, NULL, 1, 1, 'TRON', 'USDT', 'TXFeiYXxbfzEaSGwfNe7icGKW1mvE9JspF', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '248.50000000', 'ed2d686082fef9c290b4577b6d5f785f78745653f871411814ef25901caaf878', 1, '2025-07-14 01:03:00', '2025-07-14 01:03:00'),
(21, NULL, 1, 1, 'TRON', 'USDT', 'TN7wSZZ2HdjZFtg4QCWM9SCndux2u4Mw4m', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '821.00000000', '072f4540e64cec8b58c1f322f2a1ee6e486897c14dc5a0ba90f6debfbb4de2f0', 1, '2025-07-14 01:04:42', '2025-07-14 01:04:42'),
(22, NULL, 1, 1, 'TRON', 'USDT', 'TG7jWwDR4izquFHro7snSNhd5pQFxwSBuK', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '500.00000000', '1fa25436aafac34fc266508fe8ae5d323febcdc89ea5a6a382f0842c5a50651b', 1, '2025-07-14 01:04:42', '2025-07-14 01:04:42'),
(23, NULL, 1, 1, 'TRON', 'USDT', 'TNCevy1bNJAyh1chjaH92V398PyXXEpCA1', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '8000.00000000', 'a5d70644ddd72d0dc59fda4c36cbde1ede6c5c721a0a175c26cfaa02d7d5dd1e', 1, '2025-07-14 22:47:46', '2025-07-14 22:47:46'),
(24, NULL, 1, 1, 'TRON', 'USDT', 'TEW3Ux9HcjpzUbyswmU8bCnvmBsqxw9nSX', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '5000.00000000', 'f879b7210564f63dd09330f7b4f44b9c2d13f3b4677414afcc2a0f27d6228b1b', 1, '2025-07-14 22:47:46', '2025-07-14 22:47:46'),
(25, NULL, 1, 1, 'TRON', 'USDT', 'TNMitjdcT3jr8sidddKucAACM6RtywMWA6', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '260.00000000', '491bd1d998e0670a77b2a0f74f34643485819f9375f2a78b2d1dd5a76cd5eaf5', 1, '2025-07-14 22:49:37', '2025-07-14 22:49:37'),
(26, NULL, 1, 1, 'TRON', 'USDT', 'TNEn1aLNWazK6Xddj3UEPZQHFFY6yHxqTL', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '6551.00000000', 'db0a73302dc24610c44a1e22c11e643448ea85befd76be95762e0b2a1badee65', 1, '2025-07-14 22:49:37', '2025-07-14 22:49:37'),
(27, NULL, 1, 1, 'TRON', 'USDT', 'TWd1yx4osAmnTHZeoySTLP91V8GAqHYodk', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '1999.00000000', '92e744601ba0da7855d4534ea6e62baf8c114c91ecf49c482508bcfadbb17fc9', 1, '2025-07-14 22:53:23', '2025-07-14 22:53:23'),
(28, NULL, 1, 1, 'TRON', 'USDT', 'TUEB3vjcMx7mPvc9DmeDLevZU4wEnkZ8zs', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '23736.00000000', 'b5f60f45ee645408b67b83fb709a995494bc6bdb9e051898a5331b2f8171ef38', 1, '2025-07-14 22:57:29', '2025-07-14 22:57:29'),
(29, NULL, 1, 1, 'TRON', 'USDT', 'TVjdEwDNSVMZ1jRt3xeXBkMm6BnTweegjE', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '10678.06000000', '139a229bb921ca7821253bf677f2bd3afcbc0f306741f2a4675ba1c1272a9500', 1, '2025-07-14 22:59:18', '2025-07-14 22:59:18'),
(30, NULL, 1, 1, 'TRON', 'USDT', 'THJU2sSgdXTK1uqj226HywRKAbbdD3KxfR', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '5051.00000000', '688c61164fdd4dbdc4deaf0846de927ac4aa9ce8c85a37e1a74b828b7bd63a63', 1, '2025-07-14 23:01:07', '2025-07-14 23:01:07'),
(31, NULL, 1, 1, 'TRON', 'USDT', 'TSjP1vKzZAcV3riq7Mom56G2fsswhPK39n', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '338.00000000', '7ac73de231c33536fd0ac92e2bba3975d6f7741e23a76719806601bae19d7385', 1, '2025-07-14 23:06:56', '2025-07-14 23:06:56'),
(32, NULL, 1, 1, 'TRON', 'USDT', 'TJKrHoGgyw1bLfLLBTGNFnxr9MobzsZeQg', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '1500.00000000', 'b59efc59e6f3904c6489826c4a622c88c3a826ac45dee7880a538af31569483f', 1, '2025-07-14 23:06:56', '2025-07-14 23:06:56'),
(33, NULL, 1, 1, 'TRON', 'USDT', 'TUqiRSaDGn3tQPyybRZ39cwNHdzE8XADqs', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '850.00000000', 'b05497f25dd859409e83aa49b74768a211443fb755d19c07057fd869940887d3', 1, '2025-07-14 23:18:00', '2025-07-14 23:18:00'),
(34, NULL, 1, 1, 'TRON', 'USDT', 'TBUmqEng5z3Gecwr4RyzT7hDecqUyen1yR', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '8.00000000', '1e8acf28b62615b2a5cfbaafd73fdde7f45f4ba4cdf63c39b4532bdbdbf6db17', 1, '2025-07-14 23:18:00', '2025-07-14 23:18:00'),
(35, NULL, 1, 1, 'TRON', 'USDT', 'TQRhpzU5xShSwNk4yJEBdBwGMaJvRDX2Ef', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '79.00000000', 'a0b18c79cc74f8d86aa64cce05a9d6a13cb7d93b132f94de3a037908e7f963da', 1, '2025-07-15 21:19:00', '2025-07-15 21:19:00'),
(36, NULL, 1, 1, 'TRON', 'USDT', 'TUZrK9J2zyAWhAf7cCa2Hjksus8jEk62gK', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '3408.00000000', 'c39d4c6c94a2cbc279e0e5b31d0f0a0c5c61c933453cf7ee2528e5ffca2cb5de', 1, '2025-07-15 21:24:26', '2025-07-15 21:24:26'),
(37, NULL, 1, 1, 'TRON', 'USDT', 'TQ9k4ustTxpEdXGyw881LGCzY54jqLSECQ', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', '3342.00000000', '7d128d6bdb91d9cc3cbd4fb5c5b63fa88d877127ecd623d0c15d1d2ae3c32c7e', 1, '2025-07-24 13:44:05', '2025-07-24 13:44:05');

-- --------------------------------------------------------

--
-- 表的结构 `fz_recharge_method`
--

CREATE TABLE `fz_recharge_method` (
  `id` int(11) NOT NULL COMMENT '主键',
  `network` varchar(32) NOT NULL COMMENT '充值网络',
  `coin` varchar(32) NOT NULL COMMENT '币种',
  `address` varchar(128) NOT NULL COMMENT '充值地址',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态 1-启用 0-禁用',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='充值方式表';

--
-- 转存表中的数据 `fz_recharge_method`
--

INSERT INTO `fz_recharge_method` (`id`, `network`, `coin`, `address`, `status`, `created_at`, `updated_at`) VALUES
(1, 'TRC20', 'USDT', '1', 1, '2025-07-03 13:29:43', '2025-11-14 17:11:38'),
(2, 'ERC20', 'USDT', '2', 1, '2025-07-03 13:29:43', '2025-11-14 17:11:40'),
(3, 'BEP20', 'USDT', '3', 1, '2025-07-03 13:29:43', '2025-11-14 17:11:41');

-- --------------------------------------------------------

--
-- 表的结构 `fz_user`
--

CREATE TABLE `fz_user` (
  `id` int(11) NOT NULL COMMENT '用户ID',
  `admin_id` int(11) DEFAULT NULL COMMENT '管理员ID',
  `avatar` varchar(255) DEFAULT '/uploads/2025/07/04/1751642332310_24994.jpg' COMMENT '头像',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `country_code` varchar(10) DEFAULT '+86' COMMENT '国家/地区区号',
  `phone` varchar(20) DEFAULT NULL COMMENT '手机号码',
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `superior_id` int(11) DEFAULT NULL COMMENT '上级ID',
  `password` varchar(255) NOT NULL COMMENT '登录密码',
  `pay_password` varchar(255) DEFAULT NULL COMMENT '支付密码',
  `invite_code` varchar(20) DEFAULT NULL COMMENT '邀请码',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：0禁用,1正常',
  `vip_level` int(11) DEFAULT '0' COMMENT '用户等级',
  `balance` decimal(18,8) DEFAULT '0.00000000' COMMENT '账户余额',
  `frozen_balance` decimal(18,8) DEFAULT '0.00000000' COMMENT '冻结余额',
  `task_force` int(11) NOT NULL DEFAULT '0' COMMENT '任务组',
  `is_task` tinyint(1) NOT NULL DEFAULT '1' COMMENT '抢单权限：0关闭,1开启',
  `is_withdraw` tinyint(1) NOT NULL DEFAULT '1' COMMENT '提现权限：0关闭,1开启',
  `withdraw_msg` text COMMENT '提现禁语',
  `is_invite` tinyint(1) NOT NULL DEFAULT '1' COMMENT '邀请权限：0关闭,1开启',
  `task_rate` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '任务利率',
  `task_num` int(11) NOT NULL DEFAULT '0' COMMENT '任务数量',
  `other` json DEFAULT NULL COMMENT '其他信息',
  `remarks` varchar(255) DEFAULT NULL COMMENT '备注',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

--
-- 转存表中的数据 `fz_user`
--

INSERT INTO `fz_user` (`id`, `admin_id`, `avatar`, `email`, `country_code`, `phone`, `username`, `superior_id`, `password`, `pay_password`, `invite_code`, `status`, `vip_level`, `balance`, `frozen_balance`, `task_force`, `is_task`, `is_withdraw`, `withdraw_msg`, `is_invite`, `task_rate`, `task_num`, `other`, `remarks`, `created_at`, `updated_at`) VALUES
(1, NULL, '/uploads/2025/07/04/1751642332310_24994.jpg', '123456@qq.com', '86', '123456', '123456', NULL, '$2a$10$o93T1efPhh9xr6Ae51oze.O7Cor/wzO2YZC/BBVATjdGDEAKFNDdW', '$2a$10$DvfFFW5szzXeUtWWaL4EGenWbDZuhfFhu.YXIzoyus33FuBG9oALi', 'I528I8', 1, 0, '74507.97000000', '0.00000000', 3, 1, 1, '', 1, '0.01', 15, '{\"password\": \"123456\", \"last_login\": {\"ip\": \"localhost\", \"time\": \"2025-07-24T05:43:36.852Z\"}, \"device_info\": {\"os\": \"iOS\", \"browser\": \"Safari\", \"user_agent\": \"Mozilla/5.0 (iPhone; CPU iPhone OS 16_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.6 Mobile/15E148 Safari/604.1\", \"device_type\": \"mobile\"}, \"pay_password\": \"123456\"}', NULL, '2025-07-10 19:06:39', '2025-11-14 17:02:12');

-- --------------------------------------------------------

--
-- 表的结构 `fz_user_bank`
--

CREATE TABLE `fz_user_bank` (
  `id` bigint(20) UNSIGNED NOT NULL COMMENT '主键ID',
  `user_id` bigint(20) UNSIGNED NOT NULL COMMENT '用户ID',
  `name` varchar(100) NOT NULL COMMENT '持卡人姓名',
  `bank_name` varchar(100) NOT NULL COMMENT '银行名称',
  `card_number` varchar(30) NOT NULL COMMENT '银行卡号',
  `id_card` varchar(30) DEFAULT NULL COMMENT '身份证号',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户银行卡信息表';

--
-- 转存表中的数据 `fz_user_bank`
--

INSERT INTO `fz_user_bank` (`id`, `user_id`, `name`, `bank_name`, `card_number`, `id_card`, `created_at`, `updated_at`) VALUES
(1, 3, '123', '123', '123', '123', '2025-10-10 02:02:57', '2025-10-10 02:02:57');

-- --------------------------------------------------------

--
-- 表的结构 `fz_user_task`
--

CREATE TABLE `fz_user_task` (
  `id` int(11) NOT NULL COMMENT '主键ID',
  `admin_id` int(11) NOT NULL DEFAULT '0' COMMENT '管理员ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `continuous_order` text COMMENT '连续订单',
  `lucky_order` text COMMENT '幸运订单',
  `start_after` int(11) NOT NULL DEFAULT '0' COMMENT '在第几个订单之后开始',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：0关闭，1开启',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户任务表';

-- --------------------------------------------------------

--
-- 表的结构 `fz_user_wallet`
--

CREATE TABLE `fz_user_wallet` (
  `id` int(11) NOT NULL COMMENT '主键',
  `admin_id` int(11) DEFAULT NULL COMMENT '管理员ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `wallet_address` varchar(255) NOT NULL COMMENT '钱包地址',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户钱包地址表';

-- --------------------------------------------------------

--
-- 表的结构 `fz_wallet`
--

CREATE TABLE `fz_wallet` (
  `id` int(10) UNSIGNED NOT NULL COMMENT '主键ID',
  `user_id` int(10) UNSIGNED NOT NULL COMMENT '用户ID',
  `trx_balance` decimal(32,6) DEFAULT '0.000000' COMMENT 'TRX余额',
  `usdt_balance` decimal(32,6) DEFAULT '0.000000' COMMENT 'USDT余额',
  `wallet_address` varchar(128) NOT NULL COMMENT '钱包地址',
  `wallet_key` varchar(256) DEFAULT NULL COMMENT '钱包私钥',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户钱包表';

--
-- 转存表中的数据 `fz_wallet`
--

INSERT INTO `fz_wallet` (`id`, `user_id`, `trx_balance`, `usdt_balance`, `wallet_address`, `wallet_key`, `created_at`, `updated_at`) VALUES
(1, 1, '100442851.638907', '320736014.394166', 'TTd9qHyjqiUkfTxe3gotbuTMpjU8LEbpkN', NULL, '2025-07-11 03:08:50', '2025-07-12 23:09:21');

-- --------------------------------------------------------

--
-- 表的结构 `fz_withdraw`
--

CREATE TABLE `fz_withdraw` (
  `id` int(10) UNSIGNED NOT NULL COMMENT '主键ID',
  `admin_id` int(11) DEFAULT NULL COMMENT '管理员ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `name` varchar(100) NOT NULL COMMENT '持卡人姓名',
  `bank_name` varchar(100) NOT NULL COMMENT '银行名称',
  `card_number` varchar(30) NOT NULL COMMENT '银行卡号',
  `id_card` varchar(30) DEFAULT NULL COMMENT '身份证号',
  `amount` decimal(18,8) NOT NULL DEFAULT '0.00000000' COMMENT '提现金额',
  `fee` decimal(18,8) NOT NULL DEFAULT '0.00000000' COMMENT '手续费',
  `real_amount` decimal(18,8) NOT NULL DEFAULT '0.00000000' COMMENT '实际到账金额',
  `status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '状态 0待审核 1已通过 2已拒绝 3已打款',
  `remarks` varchar(255) DEFAULT NULL COMMENT '备注',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='提现记录表';

--
-- 转存表中的数据 `fz_withdraw`
--

INSERT INTO `fz_withdraw` (`id`, `admin_id`, `user_id`, `name`, `bank_name`, `card_number`, `id_card`, `amount`, `fee`, `real_amount`, `status`, `remarks`, `created_at`, `updated_at`) VALUES
(1, 1, 3, '', '', '', NULL, '10.00000000', '0.30000000', '9.70000000', 2, '123', '2025-10-10 00:04:07', '2025-10-10 00:04:26'),
(2, 2, 3, '1231', '3123', '131231213123121312312', '321321', '10.00000000', '0.30000000', '9.70000000', 0, '', '2025-10-10 01:04:40', '2025-11-04 00:27:32');

--
-- 转储表的索引
--

--
-- 表的索引 `fz_admin`
--
ALTER TABLE `fz_admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `fk_admin_user` (`user_id`);

--
-- 表的索引 `fz_admin_log`
--
ALTER TABLE `fz_admin_log`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `fz_config`
--
ALTER TABLE `fz_config`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_key` (`key`);

--
-- 表的索引 `fz_money_log`
--
ALTER TABLE `fz_money_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_related_user_id` (`related_user_id`);

--
-- 表的索引 `fz_order`
--
ALTER TABLE `fz_order`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `fz_product`
--
ALTER TABLE `fz_product`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `fz_recharge`
--
ALTER TABLE `fz_recharge`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_wallet_id` (`wallet_id`),
  ADD KEY `idx_tx_hash` (`tx_hash`);

--
-- 表的索引 `fz_recharge_method`
--
ALTER TABLE `fz_recharge_method`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `fz_user`
--
ALTER TABLE `fz_user`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `fz_user_bank`
--
ALTER TABLE `fz_user_bank`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `fz_user_task`
--
ALTER TABLE `fz_user_task`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_admin_id` (`admin_id`);

--
-- 表的索引 `fz_user_wallet`
--
ALTER TABLE `fz_user_wallet`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_user_wallet` (`user_id`,`wallet_address`);

--
-- 表的索引 `fz_wallet`
--
ALTER TABLE `fz_wallet`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- 表的索引 `fz_withdraw`
--
ALTER TABLE `fz_withdraw`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- 在导出的表使用AUTO_INCREMENT
--

--
-- 使用表AUTO_INCREMENT `fz_admin`
--
ALTER TABLE `fz_admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- 使用表AUTO_INCREMENT `fz_admin_log`
--
ALTER TABLE `fz_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `fz_config`
--
ALTER TABLE `fz_config`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID', AUTO_INCREMENT=11;

--
-- 使用表AUTO_INCREMENT `fz_money_log`
--
ALTER TABLE `fz_money_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- 使用表AUTO_INCREMENT `fz_order`
--
ALTER TABLE `fz_order`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- 使用表AUTO_INCREMENT `fz_product`
--
ALTER TABLE `fz_product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=213;

--
-- 使用表AUTO_INCREMENT `fz_recharge`
--
ALTER TABLE `fz_recharge`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键', AUTO_INCREMENT=38;

--
-- 使用表AUTO_INCREMENT `fz_recharge_method`
--
ALTER TABLE `fz_recharge_method`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键', AUTO_INCREMENT=4;

--
-- 使用表AUTO_INCREMENT `fz_user`
--
ALTER TABLE `fz_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户ID', AUTO_INCREMENT=2;

--
-- 使用表AUTO_INCREMENT `fz_user_bank`
--
ALTER TABLE `fz_user_bank`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID', AUTO_INCREMENT=2;

--
-- 使用表AUTO_INCREMENT `fz_user_task`
--
ALTER TABLE `fz_user_task`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键ID';

--
-- 使用表AUTO_INCREMENT `fz_user_wallet`
--
ALTER TABLE `fz_user_wallet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键';

--
-- 使用表AUTO_INCREMENT `fz_wallet`
--
ALTER TABLE `fz_wallet`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID', AUTO_INCREMENT=2;

--
-- 使用表AUTO_INCREMENT `fz_withdraw`
--
ALTER TABLE `fz_withdraw`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID', AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
