/*
 Navicat Premium Dump SQL

 Source Server         : 127.0.0.1
 Source Server Type    : MySQL
 Source Server Version : 80022 (8.0.22)
 Source Host           : localhost:3306
 Source Schema         : warehouse_forecast_cos

 Target Server Type    : MySQL
 Target Server Version : 80022 (8.0.22)
 File Encoding         : 65001

 Date: 21/12/2025 20:42:43
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bulletin_info
-- ----------------------------
DROP TABLE IF EXISTS `bulletin_info`;
CREATE TABLE `bulletin_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `title` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '内容',
  `date` datetime NULL DEFAULT NULL COMMENT '公告时间',
  `images` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '图册',
  `publisher` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '发布人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '公告信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of bulletin_info
-- ----------------------------
INSERT INTO `bulletin_info` VALUES (1, '小日本计划用核污染土铺路种菜', '福岛第一核电站的地势西高东低，东部朝向太平洋，为防止地下水继续流入核电站所在建筑物的地下而导致核污水增加，东电公司将1568根冻结管以1米的间距插入地下30米深处，注入冷冻材料，并利用冷冻机使其冷却到零下30摄氏度，从而将周围地基冻住，形成一道冻土屏障', '2022-03-05 10:45:41', '孙笑川.jpg', '管理员');
INSERT INTO `bulletin_info` VALUES (2, '小米高层再变动 卢伟冰卸任小米之家关联公司法人', '值得一提的是，这并不是小米集团近期首次发生高层人事变动。今年1月底，小米内部宣布集团副总裁常程因个人原因离职，小米手机产品部总经理将由手机部总裁曾学忠兼任。值得一提的是，这并不是小米集团近期首次发生高层人事变动。今年1月底，小米内部宣布集团副总裁常程因个人原因离职，小米手机产品部总经理将由手机部总裁曾学忠兼任。', '2022-03-05 10:55:19', NULL, '管理员');
INSERT INTO `bulletin_info` VALUES (4, '🐏Epic🐏', ' 本周 Epic 商店《大蜈蚣：充能版》《黑寡妇：充能版》《Epic Slayer Kit》迎来限免。', '2022-03-06 10:53:09', NULL, '管理员');
INSERT INTO `bulletin_info` VALUES (5, '苹果正式官宣 2022 春季发布会时间', '时间：3/8 10:00 a.m. PDT（北京时间 3/9 2:00 a.m.）首先依然逃不开 Mark Gurman 的爆料和预测，他表示本次发布会有望带来 iPhone SE 3 5G、iPad Air 5 以及 M2 Mac。我认为比较大的两个悬念就是，iPhone SE 3 是否继续采用老模具，以及 M2 Mac mini 是否会发布', '2022-03-06 10:54:07', NULL, '管理员');

-- ----------------------------
-- Table structure for combo_info
-- ----------------------------
DROP TABLE IF EXISTS `combo_info`;
CREATE TABLE `combo_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '套餐编号',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '套餐名称',
  `content` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '套餐管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of combo_info
-- ----------------------------
INSERT INTO `combo_info` VALUES (1, 'COMBO-16464646455', '碳酸实验', '碳酸实验 可乐两大桶 汉堡一个', '2022-03-22 18:32:01');

-- ----------------------------
-- Table structure for consumable_type
-- ----------------------------
DROP TABLE IF EXISTS `consumable_type`;
CREATE TABLE `consumable_type`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '耗材类别名称',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `pid` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '耗材类型' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of consumable_type
-- ----------------------------
INSERT INTO `consumable_type` VALUES (1, '蔬菜果实', '蔬菜果实', '2022-03-21 10:15:39', NULL);
INSERT INTO `consumable_type` VALUES (2, '非试剂类耗材', '非试剂类耗材', '2022-03-21 10:16:37', NULL);
INSERT INTO `consumable_type` VALUES (3, '实验设备', '实验设备', '2022-03-21 10:17:18', NULL);
INSERT INTO `consumable_type` VALUES (4, '分析仪器', '分析仪器', '2022-03-21 10:17:36', NULL);
INSERT INTO `consumable_type` VALUES (5, '玻璃仪器', '玻璃仪器', '2022-03-21 10:18:36', NULL);
INSERT INTO `consumable_type` VALUES (6, '日常使用', '日常使用', '2022-03-21 10:18:53', NULL);
INSERT INTO `consumable_type` VALUES (7, '电子仪器', '电子仪器', '2022-03-21 10:19:09', NULL);
INSERT INTO `consumable_type` VALUES (8, '果子', '果子', '2024-07-02 22:23:23', 1);

-- ----------------------------
-- Table structure for device_info
-- ----------------------------
DROP TABLE IF EXISTS `device_info`;
CREATE TABLE `device_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备名称',
  `type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备类型',
  `ip_address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '设备地址',
  `account` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `password` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `content` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `store_id` int NULL DEFAULT NULL COMMENT '所属库房',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '设备管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of device_info
-- ----------------------------

-- ----------------------------
-- Table structure for enterprise_info
-- ----------------------------
DROP TABLE IF EXISTS `enterprise_info`;
CREATE TABLE `enterprise_info`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '功能供应商名称',
  `abbreviation` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '单位简称或代号',
  `credit_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '统一社会信用代码',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '编码',
  `nature` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '单位性质(1:企业单位;2:事业单位;3:社会团体;4:军队单位;5:机关单位;6:其它单位;7:个体经营)',
  `nature_two` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '二级企业单位性质',
  `status` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '经营状态(1:存续2:在业3:吊销4:注销5:迁入6:迁出7:停业8:清算)',
  `corporate_representative` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '法定代表人',
  `corporate_representative_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '法定代表人身份证号',
  `corporate_representative_phone` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '法定代表人电话',
  `registered_capital` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '注册资本（万元）',
  `registered_capital_currency` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '注册资金币种',
  `establishment_date` datetime NULL DEFAULT NULL COMMENT '成立日期',
  `business_begin_date` datetime NULL DEFAULT NULL COMMENT '营业期限始期',
  `business_end_date` datetime NULL DEFAULT NULL COMMENT '营业期限止期',
  `registered_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '注册地址',
  `business_scope` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '经营范围',
  `source` varchar(0) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '来源(1:自主注册、2:邀请注册、3:企业维护)',
  `province` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省',
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '市',
  `district` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '区',
  `en_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '英文企业名称',
  `industry` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属行业',
  `unit_description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '单位简介',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `images` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `longitude` decimal(20, 8) NULL DEFAULT NULL COMMENT '经度',
  `latitude` decimal(20, 8) NULL DEFAULT NULL COMMENT '纬度',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '企业信息管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of enterprise_info
-- ----------------------------
INSERT INTO `enterprise_info` VALUES (1, '西安航空发动机公司', 'XAHH', 'G000000001', 'EP-1676641948470', '企业单位', '企业单位', '在业', '王三', '142702200008274000', '15010339541', '500', '人民币', '2020-02-14 00:00:00', '2020-02-14 00:00:00', '2020-02-14 00:00:00', '北京市朝阳区小红门', '发动机', NULL, '陕西', NULL, NULL, NULL, NULL, '西安航空发动机有限公司（英语：Xi\'an Aero-Engine Corporation，(XAEC)）。简称西航公司或西航，创建于1958年，位于西安市未央区，是中国航空发动机集团所属大型航空发动机制造企业。', NULL, 'SA1676716056669.jpg', '北京市朝阳区三台山路辅路', 116.45546000, 39.83631700);
INSERT INTO `enterprise_info` VALUES (11, '兰州航空发动机公司', 'LZHH', 'G000000002', 'EP-1676644303838', '企业单位', '企业单位', '在业', '王三', '142702200008274000', '15010339541', '50', '人民币', '2020-02-14 00:00:00', '2020-02-14 00:00:00', '2020-02-14 00:00:00', '北京市朝阳区小红门', NULL, NULL, '甘肃', '兰州', NULL, 'LZHH', '计算机', '拥有自主知识产权、专业从事无人机和通用航空轻型飞行器研发、生产及飞行培训为一体的高科技型企业，注册资本11500万元。经过多年的发展', NULL, NULL, '北京市朝阳区光华路12号院', 116.47151200, 39.91787400);

-- ----------------------------
-- Table structure for goods_belong
-- ----------------------------
DROP TABLE IF EXISTS `goods_belong`;
CREATE TABLE `goods_belong`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '物品名称',
  `type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '型号',
  `unit` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '单位',
  `amount` int NULL DEFAULT NULL COMMENT '数量',
  `type_id` int NULL DEFAULT NULL COMMENT '耗材类型',
  `num` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '申请/入库单号',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '单价',
  `create_date` datetime NULL DEFAULT NULL COMMENT '日期 ',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '物品所属' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of goods_belong
-- ----------------------------
INSERT INTO `goods_belong` VALUES (1, '卫生纸', '超韧', '卷', 5, 6, 'PUT-1647860416128', 2.00, '2022-03-21 19:00:16');
INSERT INTO `goods_belong` VALUES (2, '可口可乐', '300ml', '罐', 6, 1, 'PUT-1647860416128', 3.00, '2022-03-21 19:00:16');
INSERT INTO `goods_belong` VALUES (3, '可口可乐', '300ml', '罐', 10, 1, 'RUR-1647868056401', 3.00, '2022-03-21 21:07:36');
INSERT INTO `goods_belong` VALUES (4, '三层皇堡', '汉堡王', '个', 1, 6, 'RUR-1647868056401', 49.00, '2022-03-21 21:07:36');
INSERT INTO `goods_belong` VALUES (5, '可口可乐', '300ml', '罐', 10, 1, 'PUT-1647872344998', 3.00, '2022-03-21 22:19:05');
INSERT INTO `goods_belong` VALUES (6, '三层皇堡', '汉堡王', '个', 1, 6, 'PUT-1647872344998', 49.00, '2022-03-21 22:19:05');
INSERT INTO `goods_belong` VALUES (7, '卫生纸', '超韧', '卷', 2, 6, 'OUT-1647923561360', 2.00, '2022-03-22 12:32:41');
INSERT INTO `goods_belong` VALUES (8, '可口可乐', '300ml', '罐', 2, 1, 'OUT-1647923561360', 3.00, '2022-03-22 12:32:41');
INSERT INTO `goods_belong` VALUES (9, '卫生纸', '超韧', '卷', 1, 6, 'OUT-1647923778850', 2.00, '2022-03-22 12:36:18');
INSERT INTO `goods_belong` VALUES (10, '可口可乐', '300ml', '罐', 1, 1, 'OUT-1647923778850', 3.00, '2022-03-22 12:36:18');
INSERT INTO `goods_belong` VALUES (11, '卫生纸', '超韧', '卷', 1, 6, 'OUT-1647925932291', 2.00, '2022-03-22 13:12:12');
INSERT INTO `goods_belong` VALUES (12, '可口可乐', '300ml', '罐', 1, 1, 'OUT-1647925932291', 3.00, '2022-03-22 13:12:12');
INSERT INTO `goods_belong` VALUES (13, '三层皇堡', '汉堡王', '个', 1, 6, 'OUT-1647925955976', 49.00, '2022-03-22 13:12:36');
INSERT INTO `goods_belong` VALUES (16, '可口可乐', '300ml', '瓶', 2, 1, 'COMBO-16464646455', 8.00, '2022-03-22 18:58:53');
INSERT INTO `goods_belong` VALUES (17, '汉堡', '汉堡王', '个', 1, 6, 'COMBO-16464646455', 32.00, '2022-03-22 18:58:53');
INSERT INTO `goods_belong` VALUES (18, '大薯条', '汉堡王', '个', 1, 6, 'COMBO-16464646455', 18.00, '2022-03-22 18:58:53');
INSERT INTO `goods_belong` VALUES (19, '自攻钉', '', '盒', 5, 3, 'REQ-1647996946171', 35.00, '2022-03-23 08:55:46');
INSERT INTO `goods_belong` VALUES (20, '墙砖', '40*20', '块', 104, 1, 'REQ-1647996946171', 20.00, '2022-03-23 08:55:46');
INSERT INTO `goods_belong` VALUES (21, '油漆', '', '桶', 2, 1, 'REQ-1647996946171', 85.00, '2022-03-23 08:55:46');
INSERT INTO `goods_belong` VALUES (22, '可口可乐', '300ml', '罐', 1, 1, 'REQ-1648003352384', 3.00, '2022-03-23 10:42:32');
INSERT INTO `goods_belong` VALUES (23, '可口可乐', '300ml', '罐', 1, 1, 'OUT-1648004192010', 3.00, '2022-03-23 10:56:32');
INSERT INTO `goods_belong` VALUES (24, '华硕3080ti', 'GeForce RTX 3080Ti', '块', 3, 7, 'PUT-1648009157208', 8999.00, '2022-03-23 12:19:17');
INSERT INTO `goods_belong` VALUES (25, 'i9 9900k', '英特尔® 酷睿™ i9-9900K 处理器 ', '颗', 3, 7, 'PUT-1648009157208', 5400.00, '2022-03-23 12:19:17');
INSERT INTO `goods_belong` VALUES (26, '卫生纸', '', '卷', 2, 2, 'REQ-1648024407638', 2.00, '2022-03-23 16:33:27');
INSERT INTO `goods_belong` VALUES (27, '可口可乐', '300ml', '瓶', 2, 1, 'REQ-1668844531420', 8.00, '2022-11-19 15:55:31');
INSERT INTO `goods_belong` VALUES (28, '汉堡', '汉堡王', '个', 1, 6, 'REQ-1668844531420', 32.00, '2022-11-19 15:55:31');
INSERT INTO `goods_belong` VALUES (29, '大薯条', '汉堡王', '个', 1, 6, 'REQ-1668844531420', 18.00, '2022-11-19 15:55:31');
INSERT INTO `goods_belong` VALUES (30, 'i9 9900k', '英特尔® 酷睿™ i9-9900K 处理器 ', '颗', 1, 7, 'OUT-1668846050080', 5400.00, '2022-11-19 16:20:50');
INSERT INTO `goods_belong` VALUES (31, 'test', '1', '个', 5, 1, 'RUR-1668854421597', 10.00, '2022-11-19 18:40:21');
INSERT INTO `goods_belong` VALUES (32, 'test1', 'test1', '个', 2, 1, 'REQ-1670937379009', 10.00, '2022-12-13 21:16:19');
INSERT INTO `goods_belong` VALUES (33, 'test2', 'test2', '个', 5, 2, 'REQ-1670937379009', 10.00, '2022-12-13 21:16:19');
INSERT INTO `goods_belong` VALUES (34, 'test1', 'test1', '个', 50, 1, 'RUR-1670937452600', 10.00, '2022-12-13 21:17:32');
INSERT INTO `goods_belong` VALUES (35, 'test2', 'test1', '个', 30, 2, 'RUR-1670937452600', 20.00, '2022-12-13 21:17:32');
INSERT INTO `goods_belong` VALUES (36, 'test1', 'test1', '个', 50, 1, 'PUT-1670937523595', 10.00, '2022-12-13 21:18:43');
INSERT INTO `goods_belong` VALUES (37, 'test2', 'test1', '个', 30, 2, 'PUT-1670937523595', 20.00, '2022-12-13 21:18:43');
INSERT INTO `goods_belong` VALUES (38, 'test1', 'test1', '个', 2, 1, 'OUT-1670937567243', 10.00, '2022-12-13 21:19:27');
INSERT INTO `goods_belong` VALUES (39, 'test2', 'test2', '个', 5, 2, 'OUT-1670937567243', 10.00, '2022-12-13 21:19:27');
INSERT INTO `goods_belong` VALUES (40, 'test1', 'test1', '个', 2, 1, 'REQ-1670938564680', 10.00, '2022-12-13 21:36:04');
INSERT INTO `goods_belong` VALUES (41, 'test2', 'test2', '个', 3, 2, 'REQ-1670938564680', 10.00, '2022-12-13 21:36:04');
INSERT INTO `goods_belong` VALUES (42, 'test1', 'test1', '个', 2, 1, 'OUT-1670938649406', 10.00, '2022-12-13 21:37:29');
INSERT INTO `goods_belong` VALUES (43, 'test2', 'test2', '个', 3, 2, 'OUT-1670938649406', 10.00, '2022-12-13 21:37:29');
INSERT INTO `goods_belong` VALUES (44, '可口可乐', '300ml', '瓶', 2, 1, 'REQ-1677473941188', 8.00, '2023-02-27 12:59:01');
INSERT INTO `goods_belong` VALUES (45, '汉堡', '汉堡王', '个', 1, 6, 'REQ-1677473941188', 32.00, '2023-02-27 12:59:01');
INSERT INTO `goods_belong` VALUES (46, '大薯条', '汉堡王', '个', 10, 6, 'REQ-1677473941188', 18.00, '2023-02-27 12:59:01');
INSERT INTO `goods_belong` VALUES (47, '汉堡', '汉堡王', '个', 50, 1, 'RUR-1677474257986', 10.00, '2023-02-27 13:04:17');
INSERT INTO `goods_belong` VALUES (48, '大薯条', '汉堡王', '个', 50, 1, 'RUR-1677474257986', 8.00, '2023-02-27 13:04:17');
INSERT INTO `goods_belong` VALUES (49, '汉堡', '汉堡王', '个', 50, 1, 'PUT-1677474312232', 10.00, '2023-02-27 13:05:12');
INSERT INTO `goods_belong` VALUES (50, '大薯条', '汉堡王', '个', 50, 1, 'PUT-1677474312232', 8.00, '2023-02-27 13:05:12');
INSERT INTO `goods_belong` VALUES (51, '可口可乐', '300ml', '瓶', 2, 1, 'OUT-1677474350143', 8.00, '2023-02-27 13:05:50');
INSERT INTO `goods_belong` VALUES (52, '汉堡', '汉堡王', '个', 1, 6, 'OUT-1677474350143', 32.00, '2023-02-27 13:05:50');
INSERT INTO `goods_belong` VALUES (53, '大薯条', '汉堡王', '个', 10, 6, 'OUT-1677474350143', 18.00, '2023-02-27 13:05:50');
INSERT INTO `goods_belong` VALUES (54, '测试物品1', '测试物品1', '个', 10, 3, 'PUT-1720356915686', 80.00, '2024-07-07 20:55:15');
INSERT INTO `goods_belong` VALUES (55, '测试物品1', '测试物品1', '个', 10, 3, 'PUT-1720356927135', 80.00, '2024-07-07 20:55:27');
INSERT INTO `goods_belong` VALUES (56, '测试物品1', '测试物品1', '个', 10, 3, 'PUT-1720357604862', 80.00, '2024-07-07 21:06:44');
INSERT INTO `goods_belong` VALUES (57, '测试物品1', '测试物品1', '个', 10, 3, 'PUT-1720357684269', 80.00, '2024-07-07 21:08:04');
INSERT INTO `goods_belong` VALUES (58, '小台灯', '小米', '个', 2, 7, 'RS-1746271775642', 15.00, '2025-05-03 19:29:35');
INSERT INTO `goods_belong` VALUES (59, '小台灯', '小米', '个', 2, 7, 'PUT-1746280465428', 15.00, '2025-05-03 21:54:25');

-- ----------------------------
-- Table structure for goods_request
-- ----------------------------
DROP TABLE IF EXISTS `goods_request`;
CREATE TABLE `goods_request`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `num` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '申请单号',
  `user_id` int NULL DEFAULT NULL COMMENT '申请人',
  `content` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '申请说明',
  `process` tinyint NULL DEFAULT NULL COMMENT '申请流程 0是正在审核 1是审核通过 2驳回',
  `step` tinyint NULL DEFAULT NULL COMMENT '当前流程',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '耗材申请' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of goods_request
-- ----------------------------
INSERT INTO `goods_request` VALUES (1, 'REQ-1647996946171', 2, '实验准备', NULL, 2, '2022-03-23 08:55:46');
INSERT INTO `goods_request` VALUES (2, 'REQ-1648003352384', 2, '喝可乐', NULL, 1, '2022-03-23 10:42:32');
INSERT INTO `goods_request` VALUES (3, 'REQ-1648024407638', 2, '需要卫生纸', NULL, 0, '2022-03-23 16:33:27');
INSERT INTO `goods_request` VALUES (5, 'REQ-1670937379009', 2, 'aafasfasf', NULL, 1, '2022-12-13 21:16:19');
INSERT INTO `goods_request` VALUES (6, 'REQ-1670938564680', 2, 'asfasfa', NULL, 1, '2022-12-13 21:36:04');
INSERT INTO `goods_request` VALUES (7, 'REQ-1677473941188', 2, 'asdasfafsf', NULL, 1, '2023-02-27 12:59:01');

-- ----------------------------
-- Table structure for material_info
-- ----------------------------
DROP TABLE IF EXISTS `material_info`;
CREATE TABLE `material_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '物资编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '物资名称',
  `dept_id` int NULL DEFAULT NULL COMMENT '管理部门',
  `store_id` int NULL DEFAULT NULL COMMENT '所属库房',
  `shelves_id` int NULL DEFAULT NULL COMMENT '所属货架',
  `repair_rate` int NULL DEFAULT NULL COMMENT '维保周期/月',
  `type_id` int NULL DEFAULT NULL COMMENT '物资分类',
  `model` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '规格型号',
  `staff_id` int NULL DEFAULT NULL COMMENT '管理人',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `unit_id` int NULL DEFAULT NULL COMMENT '单位',
  `labelKey` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标签值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '物资管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of material_info
-- ----------------------------

-- ----------------------------
-- Table structure for repair_info
-- ----------------------------
DROP TABLE IF EXISTS `repair_info`;
CREATE TABLE `repair_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `num` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '单号',
  `theme` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '维保主题',
  `store_id` int NULL DEFAULT NULL COMMENT '所属库房',
  `dept_id` int NULL DEFAULT NULL COMMENT '维保部门',
  `staff_id` int NULL DEFAULT NULL COMMENT '维保人',
  `content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '维保信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of repair_info
-- ----------------------------

-- ----------------------------
-- Table structure for replenishment_info
-- ----------------------------
DROP TABLE IF EXISTS `replenishment_info`;
CREATE TABLE `replenishment_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `task_date` datetime NULL DEFAULT NULL COMMENT '预警时间',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '消息内容',
  `staff_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '经手人',
  `status` tinyint NULL DEFAULT NULL COMMENT '补货状态',
  `replenishment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '补货信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '补货通知' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of replenishment_info
-- ----------------------------
INSERT INTO `replenishment_info` VALUES (1, '2022-10-13 00:00:00', '2022-10-10库存充足', NULL, 0, '[]');
INSERT INTO `replenishment_info` VALUES (2, '2022-10-13 00:00:00', '【金士顿内存条8g】库存余量不足，当前库存为 39根【华硕TUF GAMING B660M-PLUS WIFI D4】库存余量不足，当前库存为 44块【Intel 酷睿 i9 12900K】库存余量不足，当前库存为 49块', NULL, 0, '[{\"unitPrice\":300,\"materialType\":3,\"measurementUnit\":\"根\",\"materialName\":\"金士顿内存条8g\"},{\"unitPrice\":1199,\"materialType\":3,\"measurementUnit\":\"块\",\"materialName\":\"华硕TUF GAMING B660M-PLUS WIFI D4\"},{\"unitPrice\":4390,\"materialType\":3,\"measurementUnit\":\"块\",\"materialName\":\"Intel 酷睿 i9 12900K\"}]');
INSERT INTO `replenishment_info` VALUES (3, '2022-10-15 00:00:00', '【金士顿内存条8g】库存余量不足，当前库存为 39根【华硕TUF GAMING B660M-PLUS WIFI D4】库存余量不足，当前库存为 44块【Intel 酷睿 i9 12900K】库存余量不足，当前库存为 49块', NULL, 0, '[{\"unitPrice\":300,\"quantity\":39,\"materialType\":3,\"measurementUnit\":\"根\",\"materialName\":\"金士顿内存条8g\",\"model\":\"金士顿\"},{\"unitPrice\":1199,\"quantity\":44,\"materialType\":3,\"measurementUnit\":\"块\",\"materialName\":\"华硕TUF GAMING B660M-PLUS WIFI D4\",\"model\":\"华硕TUF GAMING B660M-PLUS WIFI D4 4×DDR4 DIMM\"},{\"unitPrice\":4390,\"quantity\":49,\"materialType\":3,\"measurementUnit\":\"块\",\"materialName\":\"Intel 酷睿 i9 12900K\",\"model\":\"Intel 酷睿 i9 12900K 十六核心 二十四\"}]');
INSERT INTO `replenishment_info` VALUES (4, '2023-03-09 00:00:00', '【金士顿内存条8g】库存余量不足，当前库存为 39根【华硕TUF GAMING B660M-PLUS WIFI D4】库存余量不足，当前库存为 44块【Intel 酷睿 i9 12900K】库存余量不足，当前库存为 49块【西部数据蓝盘 1TB】库存余量不足，当前库存为 48块【希捷BarraCuda 2TB】库存余量不足，当前库存为 48块【AOC 27G2】库存余量不足，当前库存为 48个【Cherry MX3.0S Wireless机械键盘】库存余量不足，当前库存为 30个', NULL, 0, '[{\"unitPrice\":300,\"quantity\":39,\"materialType\":3,\"measurementUnit\":\"根\",\"materialName\":\"金士顿内存条8g\",\"model\":\"金士顿\"},{\"unitPrice\":1199,\"quantity\":44,\"materialType\":3,\"measurementUnit\":\"块\",\"materialName\":\"华硕TUF GAMING B660M-PLUS WIFI D4\",\"model\":\"华硕TUF GAMING B660M-PLUS WIFI D4 4×DDR4 DIMM\"},{\"unitPrice\":4390,\"quantity\":49,\"materialType\":3,\"measurementUnit\":\"块\",\"materialName\":\"Intel 酷睿 i9 12900K\",\"model\":\"Intel 酷睿 i9 12900K 十六核心 二十四\"},{\"unitPrice\":270,\"quantity\":48,\"materialType\":2,\"measurementUnit\":\"块\",\"materialName\":\"西部数据蓝盘 1TB\",\"model\":\"西部数据蓝盘 1TB 7200转 64MB SATA3（WD10\"},{\"unitPrice\":358,\"quantity\":48,\"materialType\":3,\"measurementUnit\":\"块\",\"materialName\":\"希捷BarraCuda 2TB\",\"model\":\"希捷BarraCuda 2TB 7200转 256MB SATA3（ST\"},{\"unitPrice\":1299,\"quantity\":48,\"materialType\":2,\"measurementUnit\":\"个\",\"materialName\":\"AOC 27G2\",\"model\":\"AOC 27G2 27英寸\"},{\"unitPrice\":1249,\"quantity\":30,\"materialType\":2,\"measurementUnit\":\"个\",\"materialName\":\"Cherry MX3.0S Wireless机械键盘\",\"model\":\"Cherry MX3.0S Wireless机械键盘\"}]');
INSERT INTO `replenishment_info` VALUES (5, '2023-03-15 00:00:00', '库存充足', NULL, 0, '[]');
INSERT INTO `replenishment_info` VALUES (6, '2023-03-16 00:00:00', '库存充足', NULL, 0, '[]');
INSERT INTO `replenishment_info` VALUES (7, '2024-07-03 00:00:00', '【蒙牛牛奶30瓶装】库存余量不足，当前库存为 1箱【三层皇堡】库存余量不足，请及时补货【华硕3080ti】库存余量不足，当前库存为 3块【i9 9900k】库存余量不足，当前库存为 2颗', NULL, 0, '[{\"unitPrice\":60,\"quantity\":1,\"materialType\":6,\"measurementUnit\":\"箱\",\"materialName\":\"蒙牛牛奶30瓶装\",\"model\":\"蒙牛\"},{\"unitPrice\":49,\"quantity\":0,\"materialType\":6,\"measurementUnit\":\"个\",\"materialName\":\"三层皇堡\",\"model\":\"汉堡王\"},{\"unitPrice\":8999,\"quantity\":3,\"materialType\":7,\"measurementUnit\":\"块\",\"materialName\":\"华硕3080ti\",\"model\":\"GeForce RTX 3080Ti\"},{\"unitPrice\":5400,\"quantity\":2,\"materialType\":7,\"measurementUnit\":\"颗\",\"materialName\":\"i9 9900k\",\"model\":\"英特尔® 酷睿™ i9-9900K 处理器 \"}]');
INSERT INTO `replenishment_info` VALUES (8, '2024-07-03 00:00:00', '【蒙牛牛奶30瓶装】库存余量不足，当前库存为 1箱【三层皇堡】库存余量不足，请及时补货【华硕3080ti】库存余量不足，当前库存为 3块【i9 9900k】库存余量不足，当前库存为 2颗', NULL, 0, '[{\"unitPrice\":60,\"quantity\":1,\"materialType\":6,\"measurementUnit\":\"箱\",\"materialName\":\"蒙牛牛奶30瓶装\",\"model\":\"蒙牛\"},{\"unitPrice\":49,\"quantity\":0,\"materialType\":6,\"measurementUnit\":\"个\",\"materialName\":\"三层皇堡\",\"model\":\"汉堡王\"},{\"unitPrice\":8999,\"quantity\":3,\"materialType\":7,\"measurementUnit\":\"块\",\"materialName\":\"华硕3080ti\",\"model\":\"GeForce RTX 3080Ti\"},{\"unitPrice\":5400,\"quantity\":2,\"materialType\":7,\"measurementUnit\":\"颗\",\"materialName\":\"i9 9900k\",\"model\":\"英特尔® 酷睿™ i9-9900K 处理器 \"}]');

-- ----------------------------
-- Table structure for request_supply_info
-- ----------------------------
DROP TABLE IF EXISTS `request_supply_info`;
CREATE TABLE `request_supply_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `num` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '采购申请单号',
  `content` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '采购说明',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '预计金额',
  `enterprise_id` int NULL DEFAULT NULL COMMENT '供应商ID',
  `put_address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `put_longitude` decimal(20, 8) NULL DEFAULT NULL COMMENT '经度',
  `put_latitude` decimal(20, 8) NULL DEFAULT NULL COMMENT '纬度',
  `out_address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
  `out_longitude` decimal(20, 8) NULL DEFAULT NULL COMMENT '经度',
  `out_latitude` decimal(20, 8) NULL DEFAULT NULL COMMENT '纬度',
  `logistics` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '采购物流',
  `status` int NULL DEFAULT 1 COMMENT '采购状态（1.运输中 2.已验收）',
  `create_date` datetime NULL DEFAULT NULL COMMENT '采购时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '供应采购' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of request_supply_info
-- ----------------------------
INSERT INTO `request_supply_info` VALUES (1, 'RS-1746271775642', '测试采购信息', 30.00, 1, '北京市朝阳区三台山路辅路', 116.45546000, 39.83631700, '河北省廊坊市广阳区广阳道238号', 116.69058600, 39.54343700, '[{\"remark\":\"物品已发货\",\"createDate\":\"2025-05-03T12:51:05.853Z\"}]', 2, '2025-05-03 19:29:35');

-- ----------------------------
-- Table structure for rurchase_request
-- ----------------------------
DROP TABLE IF EXISTS `rurchase_request`;
CREATE TABLE `rurchase_request`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `num` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '采购申请单号',
  `content` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '采购说明',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '预计金额',
  `process` tinyint NULL DEFAULT NULL COMMENT '采购流程 0是正在采购 1是入库完成',
  `step` tinyint NULL DEFAULT NULL COMMENT '当前流程',
  `applicant` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '申请人',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '采购申请' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of rurchase_request
-- ----------------------------
INSERT INTO `rurchase_request` VALUES (1, 'RUR-1647868056401', '我想喝可乐', 79.00, NULL, 1, '樊可', '2022-03-21 21:07:36');
INSERT INTO `rurchase_request` VALUES (2, 'RUR-1668854421597', 'test', 50.00, NULL, 0, 'fk', '2022-11-19 18:40:21');
INSERT INTO `rurchase_request` VALUES (3, 'RUR-1670937452600', 'asggasg', 1100.00, NULL, 1, 'fk', '2022-12-13 21:17:32');
INSERT INTO `rurchase_request` VALUES (4, 'RUR-1677474257986', 'afsasgfasgas', 900.00, NULL, 1, 'test', '2023-02-27 13:04:17');

-- ----------------------------
-- Table structure for scrap_info
-- ----------------------------
DROP TABLE IF EXISTS `scrap_info`;
CREATE TABLE `scrap_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `num` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '单号',
  `theme` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报废主题',
  `store_id` int NULL DEFAULT NULL COMMENT '所属库房',
  `dept_id` int NULL DEFAULT NULL COMMENT '报废部门',
  `staff_id` int NULL DEFAULT NULL COMMENT '报废人',
  `content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '物资报废' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of scrap_info
-- ----------------------------

-- ----------------------------
-- Table structure for shelves_info
-- ----------------------------
DROP TABLE IF EXISTS `shelves_info`;
CREATE TABLE `shelves_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '货架编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '货架名称',
  `store_id` int NULL DEFAULT NULL COMMENT '所属库房',
  `content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '货架信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shelves_info
-- ----------------------------

-- ----------------------------
-- Table structure for stock_info
-- ----------------------------
DROP TABLE IF EXISTS `stock_info`;
CREATE TABLE `stock_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '入库物品名称',
  `type_id` int NULL DEFAULT NULL COMMENT '物品类型',
  `type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '型号',
  `amount` int NULL DEFAULT NULL COMMENT '物品数量',
  `unit` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '物品单位',
  `content` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '单价',
  `create_date` datetime NULL DEFAULT NULL COMMENT '出/入库时间',
  `is_in` tinyint NULL DEFAULT NULL COMMENT '是否是库房数据 0.库房数据 1.入库数据 2.出库数据',
  `to_user_id` int NULL DEFAULT NULL COMMENT '出库到哪个学生',
  `parent_id` int NULL DEFAULT NULL COMMENT '入库信息对应的库房ID',
  `stock_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '库房管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of stock_info
-- ----------------------------
INSERT INTO `stock_info` VALUES (1, '卫生纸', 6, '超韧', 5, '卷', NULL, 2.00, '2025-11-01 12:56:10', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (2, '卫生纸', 6, '超韧', 9, '卷', NULL, 2.00, '2025-11-01 12:56:10', 1, NULL, 1, NULL);
INSERT INTO `stock_info` VALUES (3, '蒙牛牛奶30瓶装', 6, '蒙牛', 1, '箱', NULL, 60.00, '2025-11-01 12:56:10', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (4, '蒙牛牛奶30瓶装', 6, '蒙牛', 1, '箱', NULL, 60.00, '2025-11-01 12:56:10', 1, NULL, 3, NULL);
INSERT INTO `stock_info` VALUES (5, '卫生纸', 6, '超韧', 9, '卷', NULL, 2.00, '2025-11-01 12:56:10', 1, NULL, 1, NULL);
INSERT INTO `stock_info` VALUES (6, '卫生纸', 6, '超韧', 5, '卷', NULL, 2.00, '2025-11-02 19:00:16', 1, NULL, 1, NULL);
INSERT INTO `stock_info` VALUES (7, '可口可乐', 1, '300ml', 10, '罐', NULL, 3.00, '2025-11-02 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (8, '可口可乐', 1, '300ml', 16, '罐', NULL, 3.00, '2025-11-02 19:00:16', 1, NULL, 7, NULL);
INSERT INTO `stock_info` VALUES (9, '可口可乐', 1, '300ml', 10, '罐', NULL, 3.00, '2025-11-03 19:00:16', 1, NULL, 7, NULL);
INSERT INTO `stock_info` VALUES (10, '三层皇堡', 6, '汉堡王', 0, '个', NULL, 49.00, '2025-11-03 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (11, '三层皇堡', 6, '汉堡王', 1, '个', NULL, 49.00, '2025-11-03 19:00:16', 1, NULL, 10, NULL);
INSERT INTO `stock_info` VALUES (12, '卫生纸', 6, '超韧', 2, '卷', NULL, 2.00, '2025-11-04 19:00:16', 2, 1, 1, NULL);
INSERT INTO `stock_info` VALUES (13, '可口可乐', 1, '300ml', 2, '罐', NULL, 3.00, '2025-11-04 19:00:16', 2, 1, 7, NULL);
INSERT INTO `stock_info` VALUES (14, '卫生纸', 6, '超韧', 1, '卷', NULL, 2.00, '2025-11-04 19:00:16', 2, 1, 1, NULL);
INSERT INTO `stock_info` VALUES (15, '可口可乐', 1, '300ml', 1, '罐', NULL, 3.00, '2025-11-04 19:00:16', 2, 1, 7, NULL);
INSERT INTO `stock_info` VALUES (16, '卫生纸', 6, '超韧', 1, '卷', NULL, 2.00, '2025-11-04 19:00:16', 2, 1, 1, NULL);
INSERT INTO `stock_info` VALUES (17, '可口可乐', 1, '300ml', 1, '罐', NULL, 3.00, '2025-11-04 19:00:16', 2, 1, 7, NULL);
INSERT INTO `stock_info` VALUES (18, '三层皇堡', 6, '汉堡王', 1, '个', NULL, 49.00, '2025-11-04 19:00:16', 2, 1, 10, NULL);
INSERT INTO `stock_info` VALUES (19, '可口可乐', 1, '300ml', 1, '罐', NULL, 3.00, '2025-11-05 19:00:16', 2, 2, 7, NULL);
INSERT INTO `stock_info` VALUES (20, '华硕3080ti', 7, 'GeForce RTX 3080Ti', 3, '块', NULL, 8999.00, '2025-11-05 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (21, '华硕3080ti', 7, 'GeForce RTX 3080Ti', 3, '块', NULL, 8999.00, '2025-11-05 19:00:16', 1, NULL, 20, NULL);
INSERT INTO `stock_info` VALUES (22, 'i9 9900k', 7, '英特尔® 酷睿™ i9-9900K 处理器 ', 2, '颗', NULL, 5400.00, '2025-11-05 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (23, 'i9 9900k', 7, '英特尔® 酷睿™ i9-9900K 处理器 ', 3, '颗', NULL, 5400.00, '2025-11-05 19:00:16', 1, NULL, 22, NULL);
INSERT INTO `stock_info` VALUES (24, 'i9 9900k', 7, '英特尔® 酷睿™ i9-9900K 处理器 ', 1, '颗', NULL, 5400.00, '2025-11-06 19:00:16', 2, 2, 22, NULL);
INSERT INTO `stock_info` VALUES (25, 'test1', 1, 'test1', 50, '个', NULL, 10.00, '2025-11-06 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (26, 'test1', 1, 'test1', 50, '个', NULL, 10.00, '2025-11-06 19:00:16', 1, NULL, 25, NULL);
INSERT INTO `stock_info` VALUES (27, 'test2', 2, 'test1', 30, '个', NULL, 20.00, '2025-11-06 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (28, 'test2', 2, 'test1', 30, '个', NULL, 20.00, '2025-11-06 19:00:16', 1, NULL, 27, NULL);
INSERT INTO `stock_info` VALUES (29, 'test1', 1, 'test1', 2, '个', NULL, 10.00, '2025-11-06 19:00:16', 2, 2, 25, NULL);
INSERT INTO `stock_info` VALUES (30, 'test2', 2, 'test2', 5, '个', NULL, 10.00, '2025-11-06 19:00:16', 2, 2, 27, NULL);
INSERT INTO `stock_info` VALUES (31, 'test1', 1, 'test1', 2, '个', NULL, 10.00, '2025-11-06 19:00:16', 2, 2, 25, NULL);
INSERT INTO `stock_info` VALUES (32, 'test2', 2, 'test2', 3, '个', NULL, 10.00, '2025-11-06 19:00:16', 2, 2, 27, NULL);
INSERT INTO `stock_info` VALUES (33, '汉堡', 1, '汉堡王', 49, '个', NULL, 10.00, '2025-11-07 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (34, '汉堡', 1, '汉堡王', 50, '个', NULL, 10.00, '2025-11-07 19:00:16', 1, NULL, 33, NULL);
INSERT INTO `stock_info` VALUES (35, '大薯条', 1, '汉堡王', 40, '个', NULL, 8.00, '2025-11-07 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (36, '大薯条', 1, '汉堡王', 50, '个', NULL, 8.00, '2025-11-07 19:00:16', 1, NULL, 35, NULL);
INSERT INTO `stock_info` VALUES (37, '可口可乐', 1, '300ml', 20, '瓶', NULL, 8.00, '2025-11-07 19:00:16', 2, 2, 7, NULL);
INSERT INTO `stock_info` VALUES (38, '汉堡', 6, '汉堡王', 1, '个', NULL, 32.00, '2025-11-07 19:00:16', 2, 2, 33, NULL);
INSERT INTO `stock_info` VALUES (39, '大薯条', 6, '汉堡王', 10, '个', NULL, 18.00, '2025-11-07 19:00:16', 2, 2, 35, NULL);
INSERT INTO `stock_info` VALUES (40, '测试物品1', 3, '测试物品1', 40, '个', NULL, 80.00, '2025-11-08 19:00:16', 0, NULL, NULL, 1);
INSERT INTO `stock_info` VALUES (41, '测试物品1', 3, '测试物品1', 10, '个', NULL, 80.00, '2025-11-08 19:00:16', 1, NULL, 40, NULL);
INSERT INTO `stock_info` VALUES (42, '测试物品1', 3, '测试物品1', 10, '个', NULL, 80.00, '2025-11-08 19:00:16', 1, NULL, 40, NULL);
INSERT INTO `stock_info` VALUES (43, '测试物品1', 3, '测试物品1', 10, '个', NULL, 80.00, '2025-11-08 19:00:16', 1, NULL, 40, NULL);
INSERT INTO `stock_info` VALUES (44, '测试物品1', 3, '测试物品1', 10, '个', NULL, 80.00, '2025-11-08 19:00:16', 1, NULL, 40, NULL);
INSERT INTO `stock_info` VALUES (45, '小台灯', 7, '小米', 2, '个', NULL, 15.00, '2025-11-09 19:00:16', 0, NULL, NULL, NULL);
INSERT INTO `stock_info` VALUES (46, '小台灯', 7, '小米', 2, '个', NULL, 15.00, '2025-11-09 19:00:16', 1, NULL, 45, NULL);

-- ----------------------------
-- Table structure for stock_out
-- ----------------------------
DROP TABLE IF EXISTS `stock_out`;
CREATE TABLE `stock_out`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `num` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '单号',
  `user_id` int NULL DEFAULT NULL COMMENT '学生ID',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '总价',
  `custodian` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '保管员',
  `handler` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '经手人',
  `create_date` datetime NULL DEFAULT NULL COMMENT '出库时间',
  `apply_id` int NULL DEFAULT NULL COMMENT '申请单ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '出库管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of stock_out
-- ----------------------------
INSERT INTO `stock_out` VALUES (1, 'OUT-1647925932291', 1, 5.00, '樊可', '樊可', '2022-03-22 13:12:12', NULL);
INSERT INTO `stock_out` VALUES (2, 'OUT-1647925955976', 1, 49.00, '樊可', '樊可', '2022-03-22 13:12:35', NULL);
INSERT INTO `stock_out` VALUES (3, 'OUT-1648004192010', 2, 3.00, '管理员', '管理员', '2022-03-23 10:56:31', 2);
INSERT INTO `stock_out` VALUES (4, 'OUT-1668846050080', 2, 5400.00, '樊可', '樊可', '2022-11-19 16:20:50', NULL);
INSERT INTO `stock_out` VALUES (5, 'OUT-1670937567243', 2, 70.00, '管理员', '管理员', '2022-12-13 21:19:27', 5);
INSERT INTO `stock_out` VALUES (6, 'OUT-1670938649406', 2, 50.00, '管理员', '管理员', '2022-12-13 21:37:29', 6);
INSERT INTO `stock_out` VALUES (7, 'OUT-1677474350143', 2, 228.00, '管理员', '管理员', '2023-02-27 13:05:50', 7);

-- ----------------------------
-- Table structure for stock_put
-- ----------------------------
DROP TABLE IF EXISTS `stock_put`;
CREATE TABLE `stock_put`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `num` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '单号',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '总价',
  `custodian` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '保管人',
  `put_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '入库人',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_date` datetime NULL DEFAULT NULL COMMENT '入库时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '入库管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of stock_put
-- ----------------------------
INSERT INTO `stock_put` VALUES (1, 'PUT-1647838570459', 66.00, '樊可', '樊可', '2022-03-21耗材入库', '2022-03-21 12:56:10');
INSERT INTO `stock_put` VALUES (2, 'PUT-1647849083051', 2.00, '樊可', '樊可', '要买卫生纸了', '2022-03-21 15:51:23');
INSERT INTO `stock_put` VALUES (3, 'PUT-1647860416128', 28.00, '樊可', '樊可', '下楼买点东西', '2022-03-21 19:00:16');
INSERT INTO `stock_put` VALUES (4, 'PUT-1647872344998', 79.00, '樊可', '樊可', '采购完成，进行入库 2022-3-21 22:18', '2022-03-21 22:19:04');
INSERT INTO `stock_put` VALUES (5, 'PUT-1648009157208', 43197.00, '樊可', '樊可', '电脑配件', '2022-03-23 12:19:17');
INSERT INTO `stock_put` VALUES (6, 'PUT-1670937523595', 1100.00, 'fk', 'fk', 'gasgasgag', '2022-12-13 21:18:43');
INSERT INTO `stock_put` VALUES (7, 'PUT-1677474312232', 900.00, 'vzxvz', 'dsada', 'asfasfa', '2023-02-27 13:05:12');
INSERT INTO `stock_put` VALUES (8, 'PUT-1720356915686', 800.00, '管理员', '管理员', '', '2024-07-07 20:55:15');
INSERT INTO `stock_put` VALUES (9, 'PUT-1720356927135', 800.00, '管理员', '管理员', '', '2024-07-07 20:55:27');
INSERT INTO `stock_put` VALUES (10, 'PUT-1720357604862', 800.00, '管理员', '管理员', '', '2024-07-07 21:06:44');
INSERT INTO `stock_put` VALUES (11, 'PUT-1720357684269', 800.00, '管理员', '管理员', '', '2024-07-07 21:08:04');
INSERT INTO `stock_put` VALUES (12, 'PUT-1746279996751', 30.00, '管理员', '管理员', '测试采购信息', '2025-05-03 21:46:36');
INSERT INTO `stock_put` VALUES (13, 'PUT-1746280465428', 30.00, '管理员', '管理员', '测试采购信息', '2025-05-03 21:54:25');

-- ----------------------------
-- Table structure for storehouse_info
-- ----------------------------
DROP TABLE IF EXISTS `storehouse_info`;
CREATE TABLE `storehouse_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '库房编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '库房名称',
  `principal` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `contact` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '库房地址',
  `content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '库房管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of storehouse_info
-- ----------------------------
INSERT INTO `storehouse_info` VALUES (1, 'SH-1719842053419', '测试库房1', '樊可', '15010339301', '测试地址', '测试库房1', '2024-07-01 21:54:13');
INSERT INTO `storehouse_info` VALUES (2, 'SH-1719842069534', '测试库房2', '张三', 'xxx', '测试地址', '测试库房2', '2024-07-01 21:54:29');

-- ----------------------------
-- Table structure for student_info
-- ----------------------------
DROP TABLE IF EXISTS `student_info`;
CREATE TABLE `student_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '姓名',
  `code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '编号',
  `team` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门',
  `user_id` bigint NULL DEFAULT NULL COMMENT '所属账户',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `images` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户管理' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of student_info
-- ----------------------------
INSERT INTO `student_info` VALUES (1, '张三', NULL, '实验一组', 12, NULL, '2022-03-22 08:56:07', NULL);
INSERT INTO `student_info` VALUES (2, '李四', NULL, '实验一组', 15, NULL, '2022-03-22 22:04:18', NULL);
INSERT INTO `student_info` VALUES (3, '王五', 'PR-1720318938881', '实验一组', 16, 'xxxx', '2024-07-07 10:22:18', 'SA1720358942649.jpg');

-- ----------------------------
-- Table structure for t_dept
-- ----------------------------
DROP TABLE IF EXISTS `t_dept`;
CREATE TABLE `t_dept`  (
  `DEPT_ID` bigint NOT NULL AUTO_INCREMENT COMMENT '部门ID',
  `PARENT_ID` bigint NOT NULL COMMENT '上级部门ID',
  `DEPT_NAME` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '部门名称',
  `ORDER_NUM` double(20, 0) NULL DEFAULT NULL COMMENT '排序',
  `CREATE_TIME` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `MODIFY_TIME` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`DEPT_ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_dept
-- ----------------------------
INSERT INTO `t_dept` VALUES (1, 0, '开发部', 1, '2018-01-04 15:42:26', '2019-01-05 21:08:27');
INSERT INTO `t_dept` VALUES (2, 1, '开发一部', 1, '2018-01-04 15:42:34', '2019-01-18 00:59:37');
INSERT INTO `t_dept` VALUES (3, 1, '开发二部', 2, '2018-01-04 15:42:29', '2019-01-05 14:09:39');
INSERT INTO `t_dept` VALUES (4, 0, '市场部', 2, '2018-01-04 15:42:36', '2019-01-23 06:27:56');
INSERT INTO `t_dept` VALUES (5, 0, '人事部', 3, '2018-01-04 15:42:32', '2019-01-23 06:27:59');
INSERT INTO `t_dept` VALUES (6, 0, '测试部', 4, '2018-01-04 15:42:38', '2019-01-17 08:15:47');

-- ----------------------------
-- Table structure for t_dict
-- ----------------------------
DROP TABLE IF EXISTS `t_dict`;
CREATE TABLE `t_dict`  (
  `DICT_ID` bigint NOT NULL AUTO_INCREMENT COMMENT '字典ID',
  `KEYY` bigint NOT NULL COMMENT '键',
  `VALUEE` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '值',
  `FIELD_NAME` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '字段名称',
  `TABLE_NAME` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '表名',
  PRIMARY KEY (`DICT_ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_dict
-- ----------------------------
INSERT INTO `t_dict` VALUES (1, 0, '男', 'ssex', 't_user');
INSERT INTO `t_dict` VALUES (2, 1, '女', 'ssex', 't_user');
INSERT INTO `t_dict` VALUES (3, 2, '保密', 'ssex', 't_user');
INSERT INTO `t_dict` VALUES (4, 1, '有效', 'status', 't_user');
INSERT INTO `t_dict` VALUES (5, 0, '锁定', 'status', 't_user');
INSERT INTO `t_dict` VALUES (6, 0, '菜单', 'type', 't_menu');
INSERT INTO `t_dict` VALUES (7, 1, '按钮', 'type', 't_menu');
INSERT INTO `t_dict` VALUES (30, 0, '正常', 'status', 't_job');
INSERT INTO `t_dict` VALUES (31, 1, '暂停', 'status', 't_job');
INSERT INTO `t_dict` VALUES (32, 0, '成功', 'status', 't_job_log');
INSERT INTO `t_dict` VALUES (33, 1, '失败', 'status', 't_job_log');

-- ----------------------------
-- Table structure for t_job
-- ----------------------------
DROP TABLE IF EXISTS `t_job`;
CREATE TABLE `t_job`  (
  `JOB_ID` bigint NOT NULL AUTO_INCREMENT COMMENT '任务id',
  `BEAN_NAME` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'spring bean名称',
  `METHOD_NAME` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '方法名',
  `PARAMS` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '参数',
  `CRON_EXPRESSION` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'cron表达式',
  `STATUS` char(2) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '任务状态  0：正常  1：暂停',
  `REMARK` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `CREATE_TIME` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`JOB_ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_job
-- ----------------------------
INSERT INTO `t_job` VALUES (1, 'testTask', 'test', 'mrbird', '0/1 * * * * ?1', '1', '有参任务调度测试', '2018-02-24 16:26:14');
INSERT INTO `t_job` VALUES (2, 'testTask', 'test1', NULL, '0/10 * * * * ?', '1', '无参任务调度测试', '2018-02-24 17:06:23');
INSERT INTO `t_job` VALUES (3, 'testTask', 'test', 'hello world', '0/1 * * * * ?', '1', '有参任务调度测试,每隔一秒触发', '2018-02-26 09:28:26');
INSERT INTO `t_job` VALUES (11, 'testTask', 'test2', NULL, '0/5 * * * * ?', '1', '测试异常', '2018-02-26 11:15:30');

-- ----------------------------
-- Table structure for t_job_log
-- ----------------------------
DROP TABLE IF EXISTS `t_job_log`;
CREATE TABLE `t_job_log`  (
  `LOG_ID` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志id',
  `JOB_ID` bigint NOT NULL COMMENT '任务id',
  `BEAN_NAME` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'spring bean名称',
  `METHOD_NAME` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '方法名',
  `PARAMS` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '参数',
  `STATUS` char(2) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '任务状态    0：成功    1：失败',
  `ERROR` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '失败信息',
  `TIMES` decimal(11, 0) NULL DEFAULT NULL COMMENT '耗时(单位：毫秒)',
  `CREATE_TIME` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`LOG_ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2502 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_job_log
-- ----------------------------
INSERT INTO `t_job_log` VALUES (2450, 3, 'testTask', 'test', 'hello world', '0', NULL, 2, '2018-03-20 15:31:52');
INSERT INTO `t_job_log` VALUES (2451, 3, 'testTask', 'test', 'hello world', '0', NULL, 0, '2018-03-20 15:31:53');
INSERT INTO `t_job_log` VALUES (2452, 3, 'testTask', 'test', 'hello world', '0', NULL, 2, '2018-03-20 15:31:54');
INSERT INTO `t_job_log` VALUES (2453, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:31:55');
INSERT INTO `t_job_log` VALUES (2454, 3, 'testTask', 'test', 'hello world', '0', NULL, 0, '2018-03-20 15:31:56');
INSERT INTO `t_job_log` VALUES (2455, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:31:57');
INSERT INTO `t_job_log` VALUES (2456, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:31:59');
INSERT INTO `t_job_log` VALUES (2457, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:31:59');
INSERT INTO `t_job_log` VALUES (2458, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:32:00');
INSERT INTO `t_job_log` VALUES (2459, 3, 'testTask', 'test', 'hello world', '0', NULL, 0, '2018-03-20 15:32:01');
INSERT INTO `t_job_log` VALUES (2460, 3, 'testTask', 'test', 'hello world', '0', NULL, 5, '2018-03-20 15:32:02');
INSERT INTO `t_job_log` VALUES (2461, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:32:03');
INSERT INTO `t_job_log` VALUES (2462, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:32:04');
INSERT INTO `t_job_log` VALUES (2463, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:32:05');
INSERT INTO `t_job_log` VALUES (2464, 3, 'testTask', 'test', 'hello world', '0', NULL, 1, '2018-03-20 15:32:06');
INSERT INTO `t_job_log` VALUES (2465, 11, 'testTask', 'test2', NULL, '1', 'java.lang.NoSuchMethodException: cc.mrbird.job.task.TestTask.test2()', 0, '2018-03-20 15:32:26');
INSERT INTO `t_job_log` VALUES (2466, 2, 'testTask', 'test1', NULL, '0', NULL, 1, '2018-04-02 15:26:40');
INSERT INTO `t_job_log` VALUES (2467, 2, 'testTask', 'test1', NULL, '0', NULL, 1, '2018-04-02 15:26:50');
INSERT INTO `t_job_log` VALUES (2468, 2, 'testTask', 'test1', NULL, '0', NULL, 1, '2018-04-02 15:27:20');
INSERT INTO `t_job_log` VALUES (2469, 2, 'testTask', 'test1', NULL, '0', NULL, 3, '2018-04-02 17:29:20');
INSERT INTO `t_job_log` VALUES (2476, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:25:00');
INSERT INTO `t_job_log` VALUES (2477, 11, 'testTask', 'test2', NULL, '1', 'java.lang.NoSuchMethodException: cc.mrbird.febs.job.task.TestTask.test2()', 0, '2019-01-06 08:25:25');
INSERT INTO `t_job_log` VALUES (2478, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2479, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2480, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2481, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2482, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2483, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2484, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2485, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2486, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2487, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:15');
INSERT INTO `t_job_log` VALUES (2488, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:40:16');
INSERT INTO `t_job_log` VALUES (2489, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:17');
INSERT INTO `t_job_log` VALUES (2490, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:40:18');
INSERT INTO `t_job_log` VALUES (2491, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:19');
INSERT INTO `t_job_log` VALUES (2492, 1, 'testTask', 'test', 'mrbird', '0', NULL, 1, '2019-01-06 08:40:20');
INSERT INTO `t_job_log` VALUES (2493, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:21');
INSERT INTO `t_job_log` VALUES (2494, 1, 'testTask', 'test', 'mrbird', '0', NULL, 0, '2019-01-06 08:40:22');
INSERT INTO `t_job_log` VALUES (2495, 11, 'testTask', 'test2', NULL, '1', 'java.lang.NoSuchMethodException: cc.mrbird.febs.job.task.TestTask.test2()', 2, '2019-01-06 08:40:36');
INSERT INTO `t_job_log` VALUES (2496, 11, 'testTask', 'test2', NULL, '1', 'java.lang.NoSuchMethodException: cc.mrbird.febs.job.task.TestTask.test2()', 0, '2019-01-06 08:40:36');
INSERT INTO `t_job_log` VALUES (2497, 11, 'testTask', 'test2', NULL, '1', 'java.lang.NoSuchMethodException: cc.mrbird.febs.job.task.TestTask.test2()', 1, '2019-01-06 08:40:40');
INSERT INTO `t_job_log` VALUES (2498, 2, 'testTask', 'test1', NULL, '0', NULL, 1, '2019-01-06 11:36:20');
INSERT INTO `t_job_log` VALUES (2499, 1, 'testTask', 'test', 'mrbird', '0', NULL, 30, '2019-01-22 05:41:01');
INSERT INTO `t_job_log` VALUES (2500, 1, 'testTask', 'test', 'mrbird', '0', NULL, 9, '2019-01-23 06:28:58');
INSERT INTO `t_job_log` VALUES (2501, 1, 'testTask', 'test', 'mrbird', '0', NULL, 12, '2019-01-24 05:39:59');

-- ----------------------------
-- Table structure for t_log
-- ----------------------------
DROP TABLE IF EXISTS `t_log`;
CREATE TABLE `t_log`  (
  `ID` bigint NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `USERNAME` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作用户',
  `OPERATION` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '操作内容',
  `TIME` decimal(11, 0) NULL DEFAULT NULL COMMENT '耗时',
  `METHOD` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '操作方法',
  `PARAMS` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '方法参数',
  `IP` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作者IP',
  `CREATE_TIME` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `location` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '操作地点',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1901 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_log
-- ----------------------------
INSERT INTO `t_log` VALUES (1815, 'mrbird', '删除用户', 301, 'cc.mrbird.febs.system.controller.UserController.deleteUsers()', ' userIds: \"11\"', '127.0.0.1', '2019-01-23 06:26:43', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1816, 'mrbird', '修改菜单/按钮', 170, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=2, parentId=0, menuName=系统监控, path=/monitor, component=PageView, perms=null, icon=dashboard, type=0, orderNum=2.0, createTime=null, modifyTime=Wed Jan 23 14:27:12 CST 2019, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:27:13', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1817, 'mrbird', '修改部门', 90, 'cc.mrbird.febs.system.controller.DeptController.updateDept()', ' dept: \"Dept(deptId=4, parentId=0, deptName=市场部, orderNum=2.0, createTime=null, modifyTime=Wed Jan 23 14:27:55 CST 2019, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:27:56', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1818, 'mrbird', '修改部门', 596, 'cc.mrbird.febs.system.controller.DeptController.updateDept()', ' dept: \"Dept(deptId=5, parentId=0, deptName=人事部, orderNum=3.0, createTime=null, modifyTime=Wed Jan 23 14:27:59 CST 2019, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:28:00', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1819, 'mrbird', '执行定时任务', 146, 'cc.mrbird.febs.job.controller.JobController.runJob()', ' jobId: \"1\"', '127.0.0.1', '2019-01-23 06:28:58', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1820, 'mrbird', '新增菜单/按钮', 160, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=130, parentId=3, menuName=导出Excel, path=null, component=null, perms=user:export, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:35:15 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:35:16', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1821, 'mrbird', '新增菜单/按钮', 255, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=131, parentId=4, menuName=导出Excel, path=null, component=null, perms=role:export, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:35:36 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:35:36', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1822, 'mrbird', '新增菜单/按钮', 172, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=132, parentId=5, menuName=导出Excel, path=null, component=null, perms=menu:export, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:36:04 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:36:05', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1823, 'mrbird', '新增菜单/按钮', 188, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=133, parentId=6, menuName=导出Excel, path=null, component=null, perms=dept:export, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:36:24 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:36:25', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1824, 'mrbird', '新增菜单/按钮', 186, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=134, parentId=64, menuName=导出Excel, path=null, component=null, perms=dict:export, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:36:43 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:36:44', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1825, 'mrbird', '新增菜单/按钮', 160, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=135, parentId=3, menuName=密码重置, path=null, component=null, perms=user:reset, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:36:59 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:37:00', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1826, 'mrbird', '新增菜单/按钮', 181, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=136, parentId=10, menuName=导出Excel, path=null, component=null, perms=log:export, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:37:26 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:37:27', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1827, 'mrbird', '新增菜单/按钮', 146, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=137, parentId=102, menuName=导出Excel, path=null, component=null, perms=job:export, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:37:59 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:37:59', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1828, 'mrbird', '新增菜单/按钮', 164, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=138, parentId=109, menuName=导出Excel, path=null, component=null, perms=jobLog:export, icon=null, type=1, orderNum=null, createTime=Wed Jan 23 14:38:32 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2019-01-23 06:38:33', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1829, 'mrbird', '修改角色', 3132, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=1, roleName=管理员, remark=管理员, createTime=null, modifyTime=Wed Jan 23 14:45:28 CST 2019, createTimeFrom=null, createTimeTo=null, menuId=1,3,11,12,13,4,14,15,16,5,17,18,19,6,20,21,22,64,65,66,67,2,8,23,10,24,113,121,122,124,123,125,101,102,103,104,105,106,107,108,109,110,58,59,61,81,82,83,127,128,129,130,135,131,132,133,134,136,137,138)\"', '127.0.0.1', '2019-01-23 06:45:32', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1830, 'mrbird', '修改角色', 1730, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=2, roleName=注册用户, remark=只可查看不可操作, createTime=null, modifyTime=Wed Jan 23 15:31:07 CST 2019, createTimeFrom=null, createTimeTo=null, menuId=3,1,4,5,6,64,2,8,10,113,121,122,124,123,125,101,102,109,58,59,61,81,82,83,127,128,129)\"', '127.0.0.1', '2019-01-23 07:31:09', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1831, 'mrbird', '修改角色', 1997, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=2, roleName=注册用户, remark=可查看，新增，导出, createTime=null, modifyTime=Wed Jan 23 15:32:20 CST 2019, createTimeFrom=null, createTimeTo=null, menuId=3,1,4,5,6,64,2,8,10,113,121,122,124,123,125,101,102,109,58,59,61,81,82,83,127,128,129,130,14,17,132,20,133,65,134,136,103,137,138)\"', '127.0.0.1', '2019-01-23 07:32:22', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1832, 'mrbird', '新增角色', 1428, 'cc.mrbird.febs.system.controller.RoleController.addRole()', ' role: \"Role(roleId=72, roleName=普通用户, remark=只可查看，好可怜哦, createTime=Wed Jan 23 15:33:20 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null, menuId=1,3,4,5,6,64,2,8,10,113,121,122,124,123,127,101,102,109,58,59,61,81,82,83,128,129)\"', '127.0.0.1', '2019-01-23 07:33:22', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1833, 'mrbird', '新增用户', 338, 'cc.mrbird.febs.system.controller.UserController.addUser()', ' user: \"User(userId=12, username=jack, password=552649f10640385d0728a80a4242893e, deptId=6, deptName=null, email=jack@hotmail.com, mobile=null, status=1, createTime=Wed Jan 23 15:34:05 CST 2019, modifyTime=null, lastLoginTime=null, ssex=0, description=null, avatar=default.jpg, roleId=72, roleName=null, sortField=null, sortOrder=null, createTimeFrom=null, createTimeTo=null, id=null)\"', '127.0.0.1', '2019-01-23 07:34:06', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1834, 'mrbird', '修改角色', 2160, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=2, roleName=注册用户, remark=可查看，新增，导出, createTime=null, modifyTime=Wed Jan 23 15:37:08 CST 2019, createTimeFrom=null, createTimeTo=null, menuId=3,1,4,5,6,64,2,8,10,113,121,122,124,123,125,101,102,109,58,59,61,81,82,83,127,128,129,130,14,17,132,20,133,65,134,136,103,137,138,131)\"', '127.0.0.1', '2019-01-23 07:37:11', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1835, 'mrbird', '新增角色', 169, 'cc.mrbird.febs.system.controller.RoleController.addRole()', ' role: \"Role(roleId=73, roleName=测试xss, remark=<style>body{background:red !important}</style>, createTime=Wed Jan 23 15:47:04 CST 2019, modifyTime=null, createTimeFrom=null, createTimeTo=null, menuId=1,3)\"', '127.0.0.1', '2019-01-23 07:47:04', '内网IP|0|0|内网IP|内网IP');
INSERT INTO `t_log` VALUES (1836, 'mrbird', '删除角色', 54, 'cc.mrbird.febs.system.controller.RoleController.deleteRoles()', ' roleIds: \"73\"', '218.104.237.213', '2019-01-24 03:03:41', '中国|华东|福建省|福州市|联通');
INSERT INTO `t_log` VALUES (1837, 'mrbird', '修改用户', 39, 'cc.mrbird.febs.system.controller.UserController.updateUser()', ' user: \"User(userId=12, username=jack, password=null, deptId=6, deptName=null, email=jack@hotmail.com, mobile=null, status=1, createTime=null, modifyTime=Thu Jan 24 11:08:00 CST 2019, lastLoginTime=null, ssex=0, description=null, avatar=null, roleId=72, roleName=null, sortField=null, sortOrder=null, createTimeFrom=null, createTimeTo=null, id=null)\"', '218.104.237.213', '2019-01-24 03:08:01', '中国|华东|福建省|福州市|联通');
INSERT INTO `t_log` VALUES (1838, 'mrbird', '执行定时任务', 41, 'cc.mrbird.febs.job.controller.JobController.runJob()', ' jobId: \"1\"', '218.104.237.213', '2019-01-24 05:39:59', '中国|华东|福建省|福州市|联通');
INSERT INTO `t_log` VALUES (1839, 'mrbird', '新增菜单/按钮', 33, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=139, parentId=0, menuName=库房审核, path=/admin, component=PageView, perms=null, icon=inbox, type=0, orderNum=6.0, createTime=Sun Mar 20 20:37:34 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:37:35', '');
INSERT INTO `t_log` VALUES (1840, 'mrbird', '新增菜单/按钮', 13, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=140, parentId=0, menuName=库房申请, path=/stu, component=PageView, perms=null, icon=inbox, type=0, orderNum=7.0, createTime=Sun Mar 20 20:38:25 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:38:25', '');
INSERT INTO `t_log` VALUES (1841, 'mrbird', '新增菜单/按钮', 16, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=141, parentId=0, menuName=库房入库, path=/purchase, component=PageView, perms=, icon=inbox, type=0, orderNum=8.0, createTime=Sun Mar 20 20:39:01 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:39:01', '');
INSERT INTO `t_log` VALUES (1842, 'mrbird', '新增菜单/按钮', 18, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=142, parentId=139, menuName=采购申请, path=/admin/rurchase, component=admin/rurchase/Rurchase, perms=null, icon=calendar, type=0, orderNum=1.0, createTime=Sun Mar 20 20:41:58 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:41:59', '');
INSERT INTO `t_log` VALUES (1843, 'mrbird', '新增菜单/按钮', 13, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=143, parentId=139, menuName=耗材申请, path=/admin/goods, component=admin/goods/Goods, perms=null, icon=credit-card, type=0, orderNum=2.0, createTime=Sun Mar 20 20:42:53 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:42:54', '');
INSERT INTO `t_log` VALUES (1844, 'mrbird', '新增菜单/按钮', 15, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=144, parentId=139, menuName=入库管理, path=/admin/stockput, component=admin/stockput/Stockput, perms=null, icon=export, type=0, orderNum=3.0, createTime=Sun Mar 20 20:44:13 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:44:13', '');
INSERT INTO `t_log` VALUES (1845, 'mrbird', '新增菜单/按钮', 13, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=145, parentId=139, menuName=库房管理, path=/admin/stock, component=admin/stock/Stock, perms=null, icon=table, type=0, orderNum=4.0, createTime=Sun Mar 20 20:45:00 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:45:01', '');
INSERT INTO `t_log` VALUES (1846, 'mrbird', '新增菜单/按钮', 13, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=146, parentId=139, menuName=出库管理, path=/admin/stockout, component=admin/stockout/Stockout, perms=null, icon=share-alt, type=0, orderNum=5.0, createTime=Sun Mar 20 20:45:51 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:45:52', '');
INSERT INTO `t_log` VALUES (1847, 'mrbird', '新增菜单/按钮', 20, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=147, parentId=139, menuName=出入库明细, path=/admin/details, component=admin/details/Details, perms=null, icon=reconciliation, type=0, orderNum=6.0, createTime=Sun Mar 20 20:46:52 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:46:52', '');
INSERT INTO `t_log` VALUES (1848, 'mrbird', '新增菜单/按钮', 17, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=148, parentId=139, menuName=学生管理, path=/admin/student, component=admin/student/Student, perms=null, icon=team, type=0, orderNum=7.0, createTime=Sun Mar 20 20:47:50 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:47:51', '');
INSERT INTO `t_log` VALUES (1849, 'mrbird', '新增菜单/按钮', 18, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=149, parentId=139, menuName=套餐管理, path=/admin/combo, component=admin/combo/Combo, perms=null, icon=profile, type=0, orderNum=8.0, createTime=Sun Mar 20 20:48:47 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:48:48', '');
INSERT INTO `t_log` VALUES (1850, 'mrbird', '新增菜单/按钮', 14, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=150, parentId=139, menuName=公告信息, path=/admin/bulletin, component=admin/bulletin/Bulletin, perms=null, icon=notification, type=0, orderNum=9.0, createTime=Sun Mar 20 20:50:32 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:50:33', '');
INSERT INTO `t_log` VALUES (1851, 'mrbird', '新增菜单/按钮', 46, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=151, parentId=140, menuName=个人信息, path=/stu/user, component=stu/user/User, perms=null, icon=user, type=0, orderNum=1.0, createTime=Sun Mar 20 20:52:20 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:52:21', '');
INSERT INTO `t_log` VALUES (1852, 'mrbird', '新增菜单/按钮', 14, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=152, parentId=140, menuName=耗材申请, path=/stu/request, component=stu/request/Request, perms=null, icon=audit, type=0, orderNum=2.0, createTime=Sun Mar 20 20:54:00 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:54:01', '');
INSERT INTO `t_log` VALUES (1853, 'mrbird', '新增菜单/按钮', 13, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=153, parentId=140, menuName=领取记录, path=/stu/record, component=stu/record/Record, perms=null, icon=block, type=0, orderNum=3.0, createTime=Sun Mar 20 20:56:30 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:56:31', '');
INSERT INTO `t_log` VALUES (1854, 'mrbird', '新增菜单/按钮', 17, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=154, parentId=141, menuName=耗材采购, path=/purchase/request, component=purchase/request/Request, perms=null, icon=select, type=0, orderNum=1.0, createTime=Sun Mar 20 20:58:21 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:58:21', '');
INSERT INTO `t_log` VALUES (1855, 'mrbird', '新增菜单/按钮', 13, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=155, parentId=141, menuName=采购记录, path=/purchase/record, component=purchase/record/Record, perms=null, icon=gateway, type=0, orderNum=2.0, createTime=Sun Mar 20 20:59:24 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-20 20:59:24', '');
INSERT INTO `t_log` VALUES (1856, 'mrbird', '新增角色', 42, 'cc.mrbird.febs.system.controller.RoleController.addRole()', ' role: \"Role(roleId=74, roleName=学员, remark=, createTime=Sun Mar 20 21:05:43 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null, menuId=140,151,152,153)\"', '127.0.0.1', '2022-03-20 21:05:44', '');
INSERT INTO `t_log` VALUES (1857, 'mrbird', '新增角色', 107, 'cc.mrbird.febs.system.controller.RoleController.addRole()', ' role: \"Role(roleId=75, roleName=超级管理员, remark=, createTime=Sun Mar 20 21:06:03 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null, menuId=139,142,143,144,145,146,147,148,150,149)\"', '127.0.0.1', '2022-03-20 21:06:03', '');
INSERT INTO `t_log` VALUES (1858, 'mrbird', '新增角色', 41, 'cc.mrbird.febs.system.controller.RoleController.addRole()', ' role: \"Role(roleId=76, roleName=采购员, remark=, createTime=Sun Mar 20 21:06:12 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null, menuId=141,154,155)\"', '127.0.0.1', '2022-03-20 21:06:13', '');
INSERT INTO `t_log` VALUES (1859, 'mrbird', '新增用户', 38, 'cc.mrbird.febs.system.controller.UserController.addUser()', ' user: \"User(userId=13, username=caigou, password=f4c466b824e1ffdbd38271d52e363a93, deptId=null, deptName=null, email=null, mobile=null, status=1, createTime=Sun Mar 20 21:06:30 CST 2022, modifyTime=null, lastLoginTime=null, ssex=2, description=null, avatar=default.jpg, roleId=76, roleName=null, sortField=null, sortOrder=null, createTimeFrom=null, createTimeTo=null, id=null)\"', '127.0.0.1', '2022-03-20 21:06:30', '');
INSERT INTO `t_log` VALUES (1860, 'mrbird', '新增用户', 25, 'cc.mrbird.febs.system.controller.UserController.addUser()', ' user: \"User(userId=14, username=admin, password=3ee4a28b103216fa2d140d1979297910, deptId=null, deptName=null, email=null, mobile=null, status=1, createTime=Sun Mar 20 21:06:41 CST 2022, modifyTime=null, lastLoginTime=null, ssex=2, description=null, avatar=default.jpg, roleId=75, roleName=null, sortField=null, sortOrder=null, createTimeFrom=null, createTimeTo=null, id=null)\"', '127.0.0.1', '2022-03-20 21:06:41', '');
INSERT INTO `t_log` VALUES (1861, 'mrbird', '新增菜单/按钮', 19, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=156, parentId=139, menuName=耗材类型, path=/admin/type, component=admin/type/Type, perms=null, icon=loading-3-quarters, type=0, orderNum=10.0, createTime=Mon Mar 21 09:02:13 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-21 09:02:14', '');
INSERT INTO `t_log` VALUES (1862, 'mrbird', '修改角色', 144, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=75, roleName=超级管理员, remark=, createTime=null, modifyTime=Mon Mar 21 09:02:21 CST 2022, createTimeFrom=null, createTimeTo=null, menuId=139,142,143,144,145,146,147,148,150,149,156)\"', '127.0.0.1', '2022-03-21 09:02:22', '');
INSERT INTO `t_log` VALUES (1863, 'mrbird', '新增菜单/按钮', 24, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=157, parentId=141, menuName=采购申请, path=/purchase/rurchase, component=purchase/rurchase/Rurchase, perms=null, icon=calculator, type=0, orderNum=3.0, createTime=Mon Mar 21 15:54:28 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-21 15:54:28', '');
INSERT INTO `t_log` VALUES (1864, 'mrbird', '修改角色', 71, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=76, roleName=采购员, remark=, createTime=null, modifyTime=Mon Mar 21 15:58:19 CST 2022, createTimeFrom=null, createTimeTo=null, menuId=141,154,155,157)\"', '127.0.0.1', '2022-03-21 15:58:19', '');
INSERT INTO `t_log` VALUES (1865, 'mrbird', '修改角色', 71, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=74, roleName=学员, remark=, createTime=null, modifyTime=Tue Mar 22 22:06:52 CST 2022, createTimeFrom=null, createTimeTo=null, menuId=140,152,153)\"', '127.0.0.1', '2022-03-22 22:06:53', '');
INSERT INTO `t_log` VALUES (1866, 'mrbird', '修改菜单/按钮', 33, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=143, parentId=139, menuName=耗材审批, path=/admin/goods, component=admin/goods/Goods, perms=null, icon=credit-card, type=0, orderNum=2.0, createTime=null, modifyTime=Wed Mar 23 20:15:10 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-23 20:15:10', '');
INSERT INTO `t_log` VALUES (1867, 'mrbird', '修改菜单/按钮', 31, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=139, parentId=0, menuName=库房管理, path=/admin, component=PageView, perms=null, icon=inbox, type=0, orderNum=6.0, createTime=null, modifyTime=Thu Mar 24 08:36:51 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:36:52', '');
INSERT INTO `t_log` VALUES (1868, 'mrbird', '新增菜单/按钮', 21, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=158, parentId=0, menuName=采购管理, path=/caigou, component=PageView, perms=null, icon=file-done, type=0, orderNum=9.0, createTime=Thu Mar 24 08:38:40 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:38:41', '');
INSERT INTO `t_log` VALUES (1869, 'mrbird', '修改菜单/按钮', 27, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=142, parentId=158, menuName=采购申请, path=/admin/rurchase, component=admin/rurchase/Rurchase, perms=null, icon=calendar, type=0, orderNum=1.0, createTime=null, modifyTime=Thu Mar 24 08:39:13 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:39:14', '');
INSERT INTO `t_log` VALUES (1870, 'mrbird', '新增菜单/按钮', 17, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=159, parentId=0, menuName=人员管理, path=/student, component=PageView, perms=null, icon=user, type=0, orderNum=10.0, createTime=Thu Mar 24 08:40:17 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:40:18', '');
INSERT INTO `t_log` VALUES (1871, 'mrbird', '修改菜单/按钮', 27, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=148, parentId=159, menuName=学生管理, path=/admin/student, component=admin/student/Student, perms=null, icon=team, type=0, orderNum=7.0, createTime=null, modifyTime=Thu Mar 24 08:40:28 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:40:29', '');
INSERT INTO `t_log` VALUES (1872, 'mrbird', '新增菜单/按钮', 21, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=160, parentId=0, menuName=审批管理, path=/audit, component=PageView, perms=null, icon=gateway, type=0, orderNum=11.0, createTime=Thu Mar 24 08:41:28 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:41:28', '');
INSERT INTO `t_log` VALUES (1873, 'mrbird', '修改菜单/按钮', 21, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=143, parentId=160, menuName=耗材审批, path=/admin/goods, component=admin/goods/Goods, perms=null, icon=credit-card, type=0, orderNum=2.0, createTime=null, modifyTime=Thu Mar 24 08:41:50 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:41:51', '');
INSERT INTO `t_log` VALUES (1874, 'mrbird', '新增菜单/按钮', 22, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=161, parentId=0, menuName=公告管理, path=/gonggao, component=PageView, perms=null, icon=message, type=0, orderNum=12.0, createTime=Thu Mar 24 08:42:43 CST 2022, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:42:44', '');
INSERT INTO `t_log` VALUES (1875, 'mrbird', '修改菜单/按钮', 23, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=150, parentId=161, menuName=公告信息, path=/admin/bulletin, component=admin/bulletin/Bulletin, perms=null, icon=notification, type=0, orderNum=9.0, createTime=null, modifyTime=Thu Mar 24 08:42:59 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:42:59', '');
INSERT INTO `t_log` VALUES (1876, 'mrbird', '修改菜单/按钮', 25, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=149, parentId=139, menuName=实验耗材管理, path=/admin/combo, component=admin/combo/Combo, perms=null, icon=profile, type=0, orderNum=8.0, createTime=null, modifyTime=Thu Mar 24 08:43:40 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:43:40', '');
INSERT INTO `t_log` VALUES (1877, 'mrbird', '修改菜单/按钮', 28, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=146, parentId=139, menuName=出库管理, path=/admin/stockout, component=admin/stockout/Stockout, perms=null, icon=cluster, type=0, orderNum=5.0, createTime=null, modifyTime=Thu Mar 24 08:44:53 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:44:53', '');
INSERT INTO `t_log` VALUES (1878, 'mrbird', '修改角色', 162, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=75, roleName=超级管理员, remark=, createTime=null, modifyTime=Thu Mar 24 08:45:18 CST 2022, createTimeFrom=null, createTimeTo=null, menuId=139,142,143,144,145,146,147,148,150,149,156,159,160,161,158)\"', '127.0.0.1', '2022-03-24 08:45:19', '');
INSERT INTO `t_log` VALUES (1879, 'mrbird', '修改菜单/按钮', 43, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=141, parentId=0, menuName=采购管理, path=/purchase, component=PageView, perms=, icon=inbox, type=0, orderNum=8.0, createTime=null, modifyTime=Thu Mar 24 08:47:13 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:47:14', '');
INSERT INTO `t_log` VALUES (1880, 'mrbird', '修改菜单/按钮', 62, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=154, parentId=141, menuName=库房信息, path=/purchase/request, component=purchase/request/Request, perms=null, icon=select, type=0, orderNum=1.0, createTime=null, modifyTime=Thu Mar 24 08:47:24 CST 2022, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2022-03-24 08:47:25', '');
INSERT INTO `t_log` VALUES (1881, 'mrbird', '修改用户', 29, 'cc.mrbird.febs.system.controller.UserController.updateUser()', ' user: \"User(userId=12, username=jack, password=null, deptId=6, deptName=null, email=jack@hotmail.com, mobile=null, status=1, createTime=null, modifyTime=Sat Nov 19 17:10:30 CST 2022, lastLoginTime=null, ssex=0, description=null, avatar=null, roleId=74, roleName=null, sortField=null, sortOrder=null, createTimeFrom=null, createTimeTo=null, id=null)\"', '127.0.0.1', '2022-11-19 17:10:31', '');
INSERT INTO `t_log` VALUES (1882, 'mrbird', '修改菜单/按钮', 15, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=159, parentId=0, menuName=部门管理, path=/student, component=PageView, perms=null, icon=user, type=0, orderNum=10.0, createTime=null, modifyTime=Wed Dec 20 21:32:45 CST 2023, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2023-12-20 21:32:46', '');
INSERT INTO `t_log` VALUES (1883, 'mrbird', '修改菜单/按钮', 13, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=148, parentId=159, menuName=用户管理, path=/admin/student, component=admin/student/Student, perms=null, icon=team, type=0, orderNum=7.0, createTime=null, modifyTime=Wed Dec 20 21:32:53 CST 2023, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2023-12-20 21:32:54', '');
INSERT INTO `t_log` VALUES (1884, 'mrbird', '新增菜单/按钮', 8, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=162, parentId=159, menuName=供应商管理, path=/admin/enterprise, component=admin/enterprise/Enterprise, perms=null, icon=, type=0, orderNum=2.0, createTime=Wed Dec 20 21:36:54 CST 2023, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2023-12-20 21:36:54', '');
INSERT INTO `t_log` VALUES (1885, 'mrbird', '新增菜单/按钮', 4, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=163, parentId=159, menuName=管理员, path=/admin/admin, component=admin/admin/Admin, perms=null, icon=null, type=0, orderNum=3.0, createTime=Wed Dec 20 21:38:51 CST 2023, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2023-12-20 21:38:51', '');
INSERT INTO `t_log` VALUES (1886, 'mrbird', '修改角色', 62, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=75, roleName=超级管理员, remark=, createTime=null, modifyTime=Wed Dec 20 21:39:00 CST 2023, createTimeFrom=null, createTimeTo=null, menuId=139,142,143,144,145,146,147,148,150,149,156,159,160,161,158,162,163)\"', '127.0.0.1', '2023-12-20 21:39:01', '');
INSERT INTO `t_log` VALUES (1887, 'mrbird', '修改菜单/按钮', 19, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=162, parentId=159, menuName=供应商管理, path=/admin/enterprise, component=admin/enterprise/Enterprise, perms=null, icon=bank, type=0, orderNum=2.0, createTime=null, modifyTime=Wed Dec 20 21:45:54 CST 2023, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2023-12-20 21:45:55', '');
INSERT INTO `t_log` VALUES (1888, 'mrbird', '修改菜单/按钮', 12, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=163, parentId=159, menuName=管理员, path=/admin/admin, component=admin/admin/Admin, perms=null, icon=global, type=0, orderNum=3.0, createTime=null, modifyTime=Wed Dec 20 21:46:13 CST 2023, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2023-12-20 21:46:14', '');
INSERT INTO `t_log` VALUES (1889, 'mrbird', '新增菜单/按钮', 10, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=164, parentId=159, menuName=角色管理, path=/admin/role, component=system/role/Role, perms=null, icon=user-add, type=0, orderNum=4.0, createTime=Tue Jun 25 22:31:37 CST 2024, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2024-06-25 22:31:38', '');
INSERT INTO `t_log` VALUES (1890, 'mrbird', '修改角色', 75, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=75, roleName=超级管理员, remark=, createTime=null, modifyTime=Tue Jun 25 22:33:53 CST 2024, createTimeFrom=null, createTimeTo=null, menuId=139,142,143,144,145,146,147,148,150,149,156,159,160,161,158,162,163,164)\"', '127.0.0.1', '2024-06-25 22:33:53', '');
INSERT INTO `t_log` VALUES (1891, 'mrbird', '修改菜单/按钮', 20, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=145, parentId=139, menuName=库房物品, path=/admin/stock, component=admin/stock/Stock, perms=null, icon=table, type=0, orderNum=4.0, createTime=null, modifyTime=Tue Jun 25 22:34:41 CST 2024, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2024-06-25 22:34:42', '');
INSERT INTO `t_log` VALUES (1892, 'mrbird', '新增菜单/按钮', 6, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=165, parentId=139, menuName=库房信息, path=/admin/store, component=admin/store/Store, perms=null, icon=schedule, type=0, orderNum=2.0, createTime=Tue Jun 25 22:36:04 CST 2024, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2024-06-25 22:36:05', '');
INSERT INTO `t_log` VALUES (1893, 'mrbird', '新增菜单/按钮', 8, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=166, parentId=139, menuName=计量单位, path=/admin/unit, component=admin/unit/Unit, perms=null, icon=barcode, type=0, orderNum=8.0, createTime=Tue Jun 25 22:36:57 CST 2024, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2024-06-25 22:36:58', '');
INSERT INTO `t_log` VALUES (1894, 'mrbird', '修改角色', 60, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=75, roleName=超级管理员, remark=, createTime=null, modifyTime=Tue Jun 25 22:37:04 CST 2024, createTimeFrom=null, createTimeTo=null, menuId=139,142,143,144,145,146,147,148,150,149,156,159,160,161,158,162,163,164,165,166)\"', '127.0.0.1', '2024-06-25 22:37:05', '');
INSERT INTO `t_log` VALUES (1895, 'mrbird', '新增菜单/按钮', 10, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=167, parentId=139, menuName=物资盘点, path=/admin/replenishment, component=admin/replenishment/Replenishment, perms=null, icon=exception, type=0, orderNum=9.0, createTime=Tue Jul 02 22:42:25 CST 2024, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2024-07-02 22:42:25', '');
INSERT INTO `t_log` VALUES (1896, 'mrbird', '修改角色', 73, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=75, roleName=超级管理员, remark=, createTime=null, modifyTime=Tue Jul 02 22:42:47 CST 2024, createTimeFrom=null, createTimeTo=null, menuId=139,142,143,144,145,146,147,148,150,149,156,159,160,161,158,162,163,164,165,166,167)\"', '127.0.0.1', '2024-07-02 22:42:48', '');
INSERT INTO `t_log` VALUES (1897, 'mrbird', '新增菜单/按钮', 9, 'cc.mrbird.febs.system.controller.MenuController.addMenu()', ' menu: \"Menu(menuId=168, parentId=141, menuName=供应采购, path=/admin/request, component=admin/request/Request, perms=null, icon=exception, type=0, orderNum=4.0, createTime=Fri May 02 17:26:15 CST 2025, modifyTime=null, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2025-05-02 17:26:16', '');
INSERT INTO `t_log` VALUES (1898, 'mrbird', '修改角色', 40, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=76, roleName=采购员, remark=, createTime=null, modifyTime=Fri May 02 17:26:21 CST 2025, createTimeFrom=null, createTimeTo=null, menuId=141,154,155,157,168)\"', '127.0.0.1', '2025-05-02 17:26:22', '');
INSERT INTO `t_log` VALUES (1899, 'mrbird', '修改菜单/按钮', 20, 'cc.mrbird.febs.system.controller.MenuController.updateMenu()', ' menu: \"Menu(menuId=168, parentId=141, menuName=供应采购, path=/admin/request, component=admin/request/Rurchase, perms=null, icon=exception, type=0, orderNum=4.0, createTime=null, modifyTime=Fri May 02 21:47:45 CST 2025, createTimeFrom=null, createTimeTo=null)\"', '127.0.0.1', '2025-05-02 21:47:45', '');
INSERT INTO `t_log` VALUES (1900, 'mrbird', '修改角色', 94, 'cc.mrbird.febs.system.controller.RoleController.updateRole()', ' role: \"Role(roleId=75, roleName=超级管理员, remark=, createTime=null, modifyTime=Sun Nov 09 22:21:12 CST 2025, createTimeFrom=null, createTimeTo=null, menuId=139,142,143,144,145,146,147,148,150,149,156,159,160,161,158,162,163,164,165,166,167,169,170,171)\"', '127.0.0.1', '2025-11-09 22:21:13', '');

-- ----------------------------
-- Table structure for t_login_log
-- ----------------------------
DROP TABLE IF EXISTS `t_login_log`;
CREATE TABLE `t_login_log`  (
  `USERNAME` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `LOGIN_TIME` datetime NOT NULL COMMENT '登录时间',
  `LOCATION` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '登录地点',
  `IP` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'IP地址'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_login_log
-- ----------------------------
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-12 03:18:33', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-10 03:18:33', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-09 03:18:33', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-11 03:18:33', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-12 04:23:45', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-15 03:31:18', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-15 03:36:28', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-15 06:05:36', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-15 08:44:39', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-15 09:02:42', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-15 09:24:21', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-15 09:25:16', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-15 10:14:20', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-15 10:48:59', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-14 11:02:04', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-13 11:02:04', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-15 11:02:04', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 01:20:24', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 02:25:47', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 03:25:11', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 03:44:23', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 05:44:05', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 05:51:12', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-16 05:51:21', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 05:54:03', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 06:18:57', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 06:31:19', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-16 07:32:02', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 01:10:42', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 02:21:12', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 06:07:00', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 06:45:24', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 06:46:40', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 06:54:23', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 06:54:53', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 06:55:38', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 07:38:37', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 07:39:14', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 07:40:48', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 07:41:41', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-17 07:42:53', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-17 07:43:39', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 08:13:29', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 08:39:56', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 09:26:19', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 09:26:58', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 09:30:15', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbirdd', '2019-01-17 10:31:40', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('jack', '2019-01-17 10:41:14', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('abcd', '2019-01-17 10:47:48', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('abcd', '2019-01-17 10:48:06', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('abcd', '2019-01-17 10:48:44', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('abcd', '2019-01-17 10:51:35', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('wuyouzhugu', '2019-01-17 10:54:56', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 10:56:53', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 10:59:15', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 10:59:53', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 11:01:54', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 11:08:43', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 11:12:55', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-17 11:13:21', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 00:56:15', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 01:21:54', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 01:33:06', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 02:03:32', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 02:27:12', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 02:36:26', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 02:41:49', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 02:53:12', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 02:56:00', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 03:00:35', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 05:36:02', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 05:57:39', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 06:50:27', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 07:09:37', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 08:57:02', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-18 09:00:06', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 01:13:17', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 01:14:42', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 01:50:38', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 02:05:44', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 02:06:52', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 02:11:47', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 02:12:13', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 02:12:27', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 02:33:21', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-19 02:40:19', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 03:05:20', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 03:16:03', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 05:43:32', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 05:44:20', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 06:47:04', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 06:49:51', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 07:48:30', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 07:50:34', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 07:55:22', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 07:57:39', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 08:35:07', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 08:58:37', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-21 11:05:26', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 00:47:44', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 01:02:23', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 01:38:19', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 02:39:18', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 05:39:47', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 05:44:25', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 06:04:18', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 06:04:34', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 06:13:00', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 06:13:17', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-22 06:13:43', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-22 06:14:41', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-22 06:15:10', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('hello', '2019-01-22 06:15:48', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('hello', '2019-01-22 06:17:19', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('hello', '2019-01-22 06:18:39', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 06:19:03', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 06:20:48', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 07:04:26', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 07:06:07', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 07:06:57', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 08:37:28', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-22 10:29:50', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-23 00:50:47', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-23 01:51:42', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-23 02:58:49', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-23 06:11:14', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-23 06:46:30', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-23 06:48:25', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-23 06:51:20', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-23 07:30:25', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-23 07:34:28', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('jack', '2019-01-23 07:35:56', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-23 07:36:46', '内网IP|0|0|内网IP|内网IP', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 01:30:13', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 01:42:03', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 01:48:10', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 01:50:12', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 01:50:28', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 02:57:48', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 03:02:53', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-24 03:14:51', '中国|华东|福建省|厦门市|电信', '120.36.172.239');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 03:41:10', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 05:38:30', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 08:50:44', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('jack', '2019-01-24 08:52:03', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-24 08:52:31', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 11:12:33', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-24 11:24:04', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-24 11:47:56', '中国|华东|福建省|福州市|电信', '27.155.195.27');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-24 11:48:28', '中国|华东|福建省|福州市|电信', '27.155.195.27');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-28 01:53:06', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2019-01-28 01:53:58', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('scott', '2019-01-28 01:54:09', '中国|华东|福建省|福州市|联通', '218.104.237.213');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-20 20:35:28', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-20 22:16:36', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 08:41:45', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-21 08:55:40', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-21 08:56:37', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-21 09:02:26', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-21 10:05:48', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 10:19:46', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 11:25:24', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-21 12:41:20', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 12:41:35', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 15:50:31', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-21 15:52:02', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 15:57:59', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-21 15:58:11', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 15:58:32', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 18:04:05', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-21 19:08:24', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-21 21:05:33', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-21 21:49:31', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-22 08:01:43', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 08:17:47', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-22 08:19:51', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 08:25:26', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 09:50:21', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 11:11:14', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 12:31:20', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 14:47:57', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 17:03:23', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 18:18:19', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 19:20:16', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-22 19:22:46', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-22 19:23:50', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-22 22:04:21', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-22 22:06:30', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-22 22:06:59', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 08:09:21', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 08:09:21', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 09:29:26', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-23 09:52:36', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 10:41:03', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-23 10:42:42', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 10:46:48', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-23 10:46:57', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 10:56:59', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-23 12:16:44', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-23 15:03:00', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-23 16:05:36', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 16:09:43', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-23 16:29:07', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 16:32:30', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-23 16:33:38', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 16:39:58', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-03-23 16:48:55', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-23 16:50:19', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-23 16:52:53', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-23 20:07:37', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-24 08:32:24', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-24 08:36:20', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-24 08:45:24', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-03-24 08:46:43', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-24 08:48:02', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-24 10:13:02', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-03-24 10:37:33', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-24 10:52:17', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-28 21:31:51', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-03-28 21:34:16', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-11-19 14:56:40', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-11-19 15:02:41', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-11-19 15:31:50', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-11-19 15:48:32', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-11-19 15:49:03', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-11-19 16:20:14', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-11-19 16:21:10', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-11-19 17:09:33', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('jack', '2022-11-19 17:09:54', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2022-11-19 17:10:14', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('jack', '2022-11-19 17:10:40', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('jack', '2022-11-19 17:13:24', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-11-19 17:15:20', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-11-19 17:17:39', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-11-19 18:02:04', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-11-19 18:20:44', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-11-19 18:39:12', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-11-19 18:39:46', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-11-19 18:40:44', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-11-19 18:51:45', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-12-13 21:03:10', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-12-13 21:10:00', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-12-13 21:11:19', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-12-13 21:16:31', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2022-12-13 21:17:58', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-12-13 21:19:01', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-12-13 21:20:19', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-12-13 21:22:10', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2022-12-13 21:35:24', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2022-12-13 21:36:48', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-02-27 12:45:08', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-02-27 12:46:39', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2023-02-27 12:55:18', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2023-02-27 12:57:40', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-02-27 13:00:40', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2023-02-27 13:04:31', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-02-27 13:05:23', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2023-02-27 13:06:20', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-02-27 13:20:32', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2023-07-07 22:01:44', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-12-20 21:31:18', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2023-12-20 21:31:51', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2023-12-20 21:33:25', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-12-20 21:44:39', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2023-12-20 21:45:34', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-12-20 21:48:43', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-12-20 21:49:48', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2023-12-20 21:56:28', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2023-12-20 21:56:46', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-12-20 21:57:44', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-12-20 21:59:21', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2023-12-20 22:03:25', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2023-12-20 22:04:30', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2023-12-30 11:26:18', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2023-12-30 11:27:11', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2023-12-30 11:35:28', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2023-12-30 11:36:24', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-06-24 22:47:36', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-06-25 19:49:40', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2024-06-25 22:27:08', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-01 19:25:26', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-01 21:45:12', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-02 18:52:29', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-02 21:46:50', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-02 22:32:52', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-02 22:34:57', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2024-07-02 22:37:03', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-02 22:43:21', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-03 20:06:29', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-03 21:39:40', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-03 22:43:46', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('fank', '2024-07-04 19:34:24', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-04 19:34:27', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-04 21:52:11', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-04 22:25:58', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-05 22:19:44', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-07 10:19:26', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('pr-1720318938881', '2024-07-07 10:22:49', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-07 10:23:25', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2024-07-07 11:17:56', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2024-07-07 20:31:00', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-07 20:46:58', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2024-07-07 20:47:55', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2024-07-07 20:50:30', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-07 21:08:17', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-07 21:12:09', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('PR-1720318938881', '2024-07-07 21:50:32', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('pr-1720318938881', '2024-07-07 21:52:20', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('PR-1720318938881', '2024-07-07 21:52:35', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('PR-1720318938881', '2024-07-07 21:55:21', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('PR-1720318938881', '2024-07-07 21:57:53', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-07 21:58:58', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('PR-1720318938881', '2024-07-07 22:01:46', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('PR-1720318938881', '2024-07-07 22:02:10', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('PR-1720318938881', '2024-07-07 22:06:07', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('PR-1720318938881', '2024-07-07 22:08:00', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-07 22:14:00', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2024-07-07 22:18:00', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2024-07-07 22:21:02', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-17 20:33:15', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-07-19 22:41:07', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-12-22 09:10:18', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('lisi', '2024-12-22 09:11:31', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-12-22 09:11:53', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2024-12-22 09:15:20', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2025-05-02 10:15:13', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2025-05-02 11:42:31', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-02 17:11:51', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2025-05-02 17:16:03', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-02 17:18:50', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2025-05-02 17:23:29', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2025-05-02 17:24:58', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-02 21:44:48', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2025-05-02 21:47:20', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-02 21:47:59', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-02 23:03:49', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-03 08:53:42', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-03 19:03:49', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-03 20:28:25', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('caigou', '2025-05-03 21:28:46', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2025-11-09 22:14:36', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('mrbird', '2025-11-09 22:16:48', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2025-11-09 22:24:41', '', '127.0.0.1');
INSERT INTO `t_login_log` VALUES ('admin', '2025-11-09 23:25:20', '', '127.0.0.1');

-- ----------------------------
-- Table structure for t_menu
-- ----------------------------
DROP TABLE IF EXISTS `t_menu`;
CREATE TABLE `t_menu`  (
  `MENU_ID` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单/按钮ID',
  `PARENT_ID` bigint NOT NULL COMMENT '上级菜单ID',
  `MENU_NAME` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '菜单/按钮名称',
  `PATH` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '对应路由path',
  `COMPONENT` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '对应路由组件component',
  `PERMS` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `ICON` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图标',
  `TYPE` char(2) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '类型 0菜单 1按钮',
  `ORDER_NUM` double(20, 0) NULL DEFAULT NULL COMMENT '排序',
  `CREATE_TIME` datetime NOT NULL COMMENT '创建时间',
  `MODIFY_TIME` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`MENU_ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 172 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_menu
-- ----------------------------
INSERT INTO `t_menu` VALUES (1, 0, '系统管理', '/system', 'PageView', NULL, 'appstore-o', '0', 1, '2017-12-27 16:39:07', '2019-01-05 11:13:14');
INSERT INTO `t_menu` VALUES (2, 0, '系统监控', '/monitor', 'PageView', NULL, 'dashboard', '0', 2, '2017-12-27 16:45:51', '2019-01-23 06:27:12');
INSERT INTO `t_menu` VALUES (3, 1, '用户管理', '/system/user', 'system/user/User', 'user:view', '', '0', 1, '2017-12-27 16:47:13', '2019-01-22 06:45:55');
INSERT INTO `t_menu` VALUES (4, 1, '角色管理', '/system/role', 'system/role/Role', 'role:view', '', '0', 2, '2017-12-27 16:48:09', '2018-04-25 09:01:12');
INSERT INTO `t_menu` VALUES (5, 1, '菜单管理', '/system/menu', 'system/menu/Menu', 'menu:view', '', '0', 3, '2017-12-27 16:48:57', '2018-04-25 09:01:30');
INSERT INTO `t_menu` VALUES (6, 1, '部门管理', '/system/dept', 'system/dept/Dept', 'dept:view', '', '0', 4, '2017-12-27 16:57:33', '2018-04-25 09:01:40');
INSERT INTO `t_menu` VALUES (8, 2, '在线用户', '/monitor/online', 'monitor/Online', 'user:online', '', '0', 1, '2017-12-27 16:59:33', '2018-04-25 09:02:04');
INSERT INTO `t_menu` VALUES (10, 2, '系统日志', '/monitor/systemlog', 'monitor/SystemLog', 'log:view', '', '0', 2, '2017-12-27 17:00:50', '2018-04-25 09:02:18');
INSERT INTO `t_menu` VALUES (11, 3, '新增用户', '', '', 'user:add', NULL, '1', NULL, '2017-12-27 17:02:58', NULL);
INSERT INTO `t_menu` VALUES (12, 3, '修改用户', '', '', 'user:update', NULL, '1', NULL, '2017-12-27 17:04:07', NULL);
INSERT INTO `t_menu` VALUES (13, 3, '删除用户', '', '', 'user:delete', NULL, '1', NULL, '2017-12-27 17:04:58', NULL);
INSERT INTO `t_menu` VALUES (14, 4, '新增角色', '', '', 'role:add', NULL, '1', NULL, '2017-12-27 17:06:38', NULL);
INSERT INTO `t_menu` VALUES (15, 4, '修改角色', '', '', 'role:update', NULL, '1', NULL, '2017-12-27 17:06:38', NULL);
INSERT INTO `t_menu` VALUES (16, 4, '删除角色', '', '', 'role:delete', NULL, '1', NULL, '2017-12-27 17:06:38', NULL);
INSERT INTO `t_menu` VALUES (17, 5, '新增菜单', '', '', 'menu:add', NULL, '1', NULL, '2017-12-27 17:08:02', NULL);
INSERT INTO `t_menu` VALUES (18, 5, '修改菜单', '', '', 'menu:update', NULL, '1', NULL, '2017-12-27 17:08:02', NULL);
INSERT INTO `t_menu` VALUES (19, 5, '删除菜单', '', '', 'menu:delete', NULL, '1', NULL, '2017-12-27 17:08:02', NULL);
INSERT INTO `t_menu` VALUES (20, 6, '新增部门', '', '', 'dept:add', NULL, '1', NULL, '2017-12-27 17:09:24', NULL);
INSERT INTO `t_menu` VALUES (21, 6, '修改部门', '', '', 'dept:update', NULL, '1', NULL, '2017-12-27 17:09:24', NULL);
INSERT INTO `t_menu` VALUES (22, 6, '删除部门', '', '', 'dept:delete', NULL, '1', NULL, '2017-12-27 17:09:24', NULL);
INSERT INTO `t_menu` VALUES (23, 8, '踢出用户', '', '', 'user:kickout', NULL, '1', NULL, '2017-12-27 17:11:13', NULL);
INSERT INTO `t_menu` VALUES (24, 10, '删除日志', '', '', 'log:delete', NULL, '1', NULL, '2017-12-27 17:11:45', NULL);
INSERT INTO `t_menu` VALUES (58, 0, '网络资源', '/web', 'PageView', NULL, 'compass', '0', 4, '2018-01-12 15:28:48', '2018-01-22 19:49:26');
INSERT INTO `t_menu` VALUES (59, 58, '天气查询', '/web/weather', 'web/Weather', 'weather:view', '', '0', 1, '2018-01-12 15:40:02', '2019-01-22 05:43:19');
INSERT INTO `t_menu` VALUES (61, 58, '每日一文', '/web/dailyArticle', 'web/DailyArticle', 'article:view', '', '0', 2, '2018-01-15 17:17:14', '2019-01-22 05:43:27');
INSERT INTO `t_menu` VALUES (64, 1, '字典管理', '/system/dict', 'system/dict/Dict', 'dict:view', '', '0', 5, '2018-01-18 10:38:25', '2018-04-25 09:01:50');
INSERT INTO `t_menu` VALUES (65, 64, '新增字典', '', '', 'dict:add', NULL, '1', NULL, '2018-01-18 19:10:08', NULL);
INSERT INTO `t_menu` VALUES (66, 64, '修改字典', '', '', 'dict:update', NULL, '1', NULL, '2018-01-18 19:10:27', NULL);
INSERT INTO `t_menu` VALUES (67, 64, '删除字典', '', '', 'dict:delete', NULL, '1', NULL, '2018-01-18 19:10:47', NULL);
INSERT INTO `t_menu` VALUES (81, 58, '影视资讯', '/web/movie', 'EmptyPageView', NULL, NULL, '0', 3, '2018-01-22 14:12:59', '2019-01-22 05:43:35');
INSERT INTO `t_menu` VALUES (82, 81, '正在热映', '/web/movie/hot', 'web/MovieHot', 'movie:hot', '', '0', 1, '2018-01-22 14:13:47', '2019-01-22 05:43:52');
INSERT INTO `t_menu` VALUES (83, 81, '即将上映', '/web/movie/coming', 'web/MovieComing', 'movie:coming', '', '0', 2, '2018-01-22 14:14:36', '2019-01-22 05:43:58');
INSERT INTO `t_menu` VALUES (101, 0, '任务调度', '/job', 'PageView', NULL, 'clock-circle-o', '0', 3, '2018-01-11 15:52:57', NULL);
INSERT INTO `t_menu` VALUES (102, 101, '定时任务', '/job/job', 'quartz/job/Job', 'job:view', '', '0', 1, '2018-02-24 15:53:53', '2019-01-22 05:42:50');
INSERT INTO `t_menu` VALUES (103, 102, '新增任务', '', '', 'job:add', NULL, '1', NULL, '2018-02-24 15:55:10', NULL);
INSERT INTO `t_menu` VALUES (104, 102, '修改任务', '', '', 'job:update', NULL, '1', NULL, '2018-02-24 15:55:53', NULL);
INSERT INTO `t_menu` VALUES (105, 102, '删除任务', '', '', 'job:delete', NULL, '1', NULL, '2018-02-24 15:56:18', NULL);
INSERT INTO `t_menu` VALUES (106, 102, '暂停任务', '', '', 'job:pause', NULL, '1', NULL, '2018-02-24 15:57:08', NULL);
INSERT INTO `t_menu` VALUES (107, 102, '恢复任务', '', '', 'job:resume', NULL, '1', NULL, '2018-02-24 15:58:21', NULL);
INSERT INTO `t_menu` VALUES (108, 102, '立即执行任务', '', '', 'job:run', NULL, '1', NULL, '2018-02-24 15:59:45', NULL);
INSERT INTO `t_menu` VALUES (109, 101, '调度日志', '/job/log', 'quartz/log/JobLog', 'jobLog:view', '', '0', 2, '2018-02-24 16:00:45', '2019-01-22 05:42:59');
INSERT INTO `t_menu` VALUES (110, 109, '删除日志', '', '', 'jobLog:delete', NULL, '1', NULL, '2018-02-24 16:01:21', NULL);
INSERT INTO `t_menu` VALUES (113, 2, 'Redis监控', '/monitor/redis/info', 'monitor/RedisInfo', 'redis:view', '', '0', 3, '2018-06-28 14:29:42', NULL);
INSERT INTO `t_menu` VALUES (121, 2, '请求追踪', '/monitor/httptrace', 'monitor/Httptrace', NULL, NULL, '0', 4, '2019-01-18 02:30:29', NULL);
INSERT INTO `t_menu` VALUES (122, 2, '系统信息', '/monitor/system', 'EmptyPageView', NULL, NULL, '0', 5, '2019-01-18 02:31:48', '2019-01-18 02:39:46');
INSERT INTO `t_menu` VALUES (123, 122, 'Tomcat信息', '/monitor/system/tomcatinfo', 'monitor/TomcatInfo', NULL, NULL, '0', 2, '2019-01-18 02:32:53', '2019-01-18 02:46:57');
INSERT INTO `t_menu` VALUES (124, 122, 'JVM信息', '/monitor/system/jvminfo', 'monitor/JvmInfo', NULL, NULL, '0', 1, '2019-01-18 02:33:30', '2019-01-18 02:46:51');
INSERT INTO `t_menu` VALUES (127, 122, '服务器信息', '/monitor/system/info', 'monitor/SystemInfo', NULL, NULL, '0', 3, '2019-01-21 07:53:43', '2019-01-21 07:57:00');
INSERT INTO `t_menu` VALUES (128, 0, '其他模块', '/others', 'PageView', NULL, 'coffee', '0', 5, '2019-01-22 06:49:59', '2019-01-22 06:50:13');
INSERT INTO `t_menu` VALUES (129, 128, '导入导出', '/others/excel', 'others/Excel', NULL, NULL, '0', 1, '2019-01-22 06:51:36', '2019-01-22 07:06:45');
INSERT INTO `t_menu` VALUES (130, 3, '导出Excel', NULL, NULL, 'user:export', NULL, '1', NULL, '2019-01-23 06:35:16', NULL);
INSERT INTO `t_menu` VALUES (131, 4, '导出Excel', NULL, NULL, 'role:export', NULL, '1', NULL, '2019-01-23 06:35:36', NULL);
INSERT INTO `t_menu` VALUES (132, 5, '导出Excel', NULL, NULL, 'menu:export', NULL, '1', NULL, '2019-01-23 06:36:05', NULL);
INSERT INTO `t_menu` VALUES (133, 6, '导出Excel', NULL, NULL, 'dept:export', NULL, '1', NULL, '2019-01-23 06:36:25', NULL);
INSERT INTO `t_menu` VALUES (134, 64, '导出Excel', NULL, NULL, 'dict:export', NULL, '1', NULL, '2019-01-23 06:36:43', NULL);
INSERT INTO `t_menu` VALUES (135, 3, '密码重置', NULL, NULL, 'user:reset', NULL, '1', NULL, '2019-01-23 06:37:00', NULL);
INSERT INTO `t_menu` VALUES (136, 10, '导出Excel', NULL, NULL, 'log:export', NULL, '1', NULL, '2019-01-23 06:37:27', NULL);
INSERT INTO `t_menu` VALUES (137, 102, '导出Excel', NULL, NULL, 'job:export', NULL, '1', NULL, '2019-01-23 06:37:59', NULL);
INSERT INTO `t_menu` VALUES (138, 109, '导出Excel', NULL, NULL, 'jobLog:export', NULL, '1', NULL, '2019-01-23 06:38:32', NULL);
INSERT INTO `t_menu` VALUES (139, 0, '库房管理', '/admin', 'PageView', NULL, 'inbox', '0', 6, '2022-03-20 20:37:35', '2022-03-24 08:36:52');
INSERT INTO `t_menu` VALUES (140, 0, '库房申请', '/stu', 'PageView', NULL, 'inbox', '0', 7, '2022-03-20 20:38:25', NULL);
INSERT INTO `t_menu` VALUES (141, 0, '采购管理', '/purchase', 'PageView', '', 'inbox', '0', 8, '2022-03-20 20:39:01', '2022-03-24 08:47:14');
INSERT INTO `t_menu` VALUES (142, 158, '采购申请', '/admin/rurchase', 'admin/rurchase/Rurchase', NULL, 'calendar', '0', 1, '2022-03-20 20:41:59', '2022-03-24 08:39:14');
INSERT INTO `t_menu` VALUES (143, 160, '物品审批', '/admin/goods', 'admin/goods/Goods', NULL, 'credit-card', '0', 2, '2022-03-20 20:42:54', '2022-03-24 08:41:51');
INSERT INTO `t_menu` VALUES (144, 139, '入库管理', '/admin/stockput', 'admin/stockput/Stockput', NULL, 'export', '0', 3, '2022-03-20 20:44:13', NULL);
INSERT INTO `t_menu` VALUES (145, 139, '库房物品', '/admin/stock', 'admin/stock/Stock', NULL, 'table', '0', 4, '2022-03-20 20:45:01', '2024-06-25 22:34:42');
INSERT INTO `t_menu` VALUES (146, 139, '出库管理', '/admin/stockout', 'admin/stockout/Stockout', NULL, 'cluster', '0', 5, '2022-03-20 20:45:52', '2022-03-24 08:44:53');
INSERT INTO `t_menu` VALUES (147, 139, '出入库明细', '/admin/details', 'admin/details/Details', NULL, 'reconciliation', '0', 6, '2022-03-20 20:46:52', NULL);
INSERT INTO `t_menu` VALUES (148, 159, '用户管理', '/admin/student', 'admin/student/Student', NULL, 'team', '0', 7, '2022-03-20 20:47:51', '2023-12-20 21:32:54');
INSERT INTO `t_menu` VALUES (149, 139, '采购组合', '/admin/combo', 'admin/combo/Combo', NULL, 'profile', '0', 8, '2022-03-20 20:48:48', '2022-03-24 08:43:40');
INSERT INTO `t_menu` VALUES (150, 161, '公告信息', '/admin/bulletin', 'admin/bulletin/Bulletin', NULL, 'notification', '0', 9, '2022-03-20 20:50:33', '2022-03-24 08:42:59');
INSERT INTO `t_menu` VALUES (151, 140, '个人信息', '/stu/user', 'stu/user/User', NULL, 'user', '0', 1, '2022-03-20 20:52:21', NULL);
INSERT INTO `t_menu` VALUES (152, 140, '采购申请', '/stu/request', 'stu/request/Request', NULL, 'audit', '0', 2, '2022-03-20 20:54:01', NULL);
INSERT INTO `t_menu` VALUES (153, 140, '领取记录', '/stu/record', 'stu/record/Record', NULL, 'block', '0', 3, '2022-03-20 20:56:31', NULL);
INSERT INTO `t_menu` VALUES (154, 141, '库房信息', '/purchase/request', 'purchase/request/Request', NULL, 'select', '0', 1, '2022-03-20 20:58:21', '2022-03-24 08:47:25');
INSERT INTO `t_menu` VALUES (155, 141, '采购记录', '/purchase/record', 'purchase/record/Record', NULL, 'gateway', '0', 2, '2022-03-20 20:59:24', NULL);
INSERT INTO `t_menu` VALUES (156, 139, '物品类型', '/admin/type', 'admin/type/Type', NULL, 'loading-3-quarters', '0', 10, '2022-03-21 09:02:14', NULL);
INSERT INTO `t_menu` VALUES (157, 141, '采购申请', '/purchase/rurchase', 'purchase/rurchase/Rurchase', NULL, 'calculator', '0', 3, '2022-03-21 15:54:28', NULL);
INSERT INTO `t_menu` VALUES (158, 0, '采购管理', '/caigou', 'PageView', NULL, 'file-done', '0', 9, '2022-03-24 08:38:41', NULL);
INSERT INTO `t_menu` VALUES (159, 0, '部门管理', '/student', 'PageView', NULL, 'user', '0', 10, '2022-03-24 08:40:18', '2023-12-20 21:32:46');
INSERT INTO `t_menu` VALUES (160, 0, '审批管理', '/audit', 'PageView', NULL, 'gateway', '0', 11, '2022-03-24 08:41:28', NULL);
INSERT INTO `t_menu` VALUES (161, 0, '公告管理', '/gonggao', 'PageView', NULL, 'message', '0', 12, '2022-03-24 08:42:44', NULL);
INSERT INTO `t_menu` VALUES (162, 159, '供应商管理', '/admin/enterprise', 'admin/enterprise/Enterprise', NULL, 'bank', '0', 2, '2023-12-20 21:36:54', '2023-12-20 21:45:55');
INSERT INTO `t_menu` VALUES (163, 159, '管理员', '/admin/admin', 'admin/admin/Admin', NULL, 'global', '0', 3, '2023-12-20 21:38:51', '2023-12-20 21:46:14');
INSERT INTO `t_menu` VALUES (164, 159, '角色管理', '/admin/role', 'system/role/Role', NULL, 'user-add', '0', 4, '2024-06-25 22:31:38', NULL);
INSERT INTO `t_menu` VALUES (165, 139, '库房信息', '/admin/store', 'admin/store/Store', NULL, 'schedule', '0', 2, '2024-06-25 22:36:05', NULL);
INSERT INTO `t_menu` VALUES (166, 139, '计量单位', '/admin/unit', 'admin/unit/Unit', NULL, 'barcode', '0', 8, '2024-06-25 22:36:58', NULL);
INSERT INTO `t_menu` VALUES (167, 139, '物资盘点', '/admin/replenishment', 'admin/replenishment/Replenishment', NULL, 'exception', '0', 9, '2024-07-02 22:42:25', NULL);
INSERT INTO `t_menu` VALUES (168, 141, '供应采购', '/admin/request', 'admin/request/Rurchase', NULL, 'exception', '0', 4, '2025-05-02 17:26:16', '2025-05-02 21:47:45');
INSERT INTO `t_menu` VALUES (169, 0, '平台分析', '/prediction', 'PageView', NULL, 'tags', '0', 9, '2025-10-24 21:38:11', NULL);
INSERT INTO `t_menu` VALUES (170, 169, '出库预测', '/prediction/sales', 'prediction/sales/Sales', NULL, 'line-chart', '0', 1, '2025-10-24 21:39:07', NULL);
INSERT INTO `t_menu` VALUES (171, 169, '库存需求', '/prediction/inventory', 'prediction/inventory/Inventory', NULL, 'pie-chart', '0', 2, '2025-10-24 21:39:51', NULL);

-- ----------------------------
-- Table structure for t_role
-- ----------------------------
DROP TABLE IF EXISTS `t_role`;
CREATE TABLE `t_role`  (
  `ROLE_ID` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `ROLE_NAME` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '角色名称',
  `REMARK` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色描述',
  `CREATE_TIME` datetime NOT NULL COMMENT '创建时间',
  `MODIFY_TIME` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`ROLE_ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 77 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_role
-- ----------------------------
INSERT INTO `t_role` VALUES (1, '管理员', '管理员', '2017-12-27 16:23:11', '2019-01-23 06:45:29');
INSERT INTO `t_role` VALUES (2, '注册用户', '可查看，新增，导出', '2019-01-04 14:11:28', '2019-01-23 07:37:08');
INSERT INTO `t_role` VALUES (72, '普通用户', '只可查看，好可怜哦', '2019-01-23 07:33:20', NULL);
INSERT INTO `t_role` VALUES (74, '用户', '', '2022-03-20 21:05:44', '2022-03-22 22:06:53');
INSERT INTO `t_role` VALUES (75, '超级管理员', '', '2022-03-20 21:06:03', '2025-11-09 22:21:13');
INSERT INTO `t_role` VALUES (76, '采购员', '', '2022-03-20 21:06:13', '2025-05-02 17:26:21');

-- ----------------------------
-- Table structure for t_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `t_role_menu`;
CREATE TABLE `t_role_menu`  (
  `ROLE_ID` bigint NOT NULL,
  `MENU_ID` bigint NOT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色菜单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_role_menu
-- ----------------------------
INSERT INTO `t_role_menu` VALUES (1, 1);
INSERT INTO `t_role_menu` VALUES (1, 3);
INSERT INTO `t_role_menu` VALUES (1, 11);
INSERT INTO `t_role_menu` VALUES (1, 12);
INSERT INTO `t_role_menu` VALUES (1, 13);
INSERT INTO `t_role_menu` VALUES (1, 4);
INSERT INTO `t_role_menu` VALUES (1, 14);
INSERT INTO `t_role_menu` VALUES (1, 15);
INSERT INTO `t_role_menu` VALUES (1, 16);
INSERT INTO `t_role_menu` VALUES (1, 5);
INSERT INTO `t_role_menu` VALUES (1, 17);
INSERT INTO `t_role_menu` VALUES (1, 18);
INSERT INTO `t_role_menu` VALUES (1, 19);
INSERT INTO `t_role_menu` VALUES (1, 6);
INSERT INTO `t_role_menu` VALUES (1, 20);
INSERT INTO `t_role_menu` VALUES (1, 21);
INSERT INTO `t_role_menu` VALUES (1, 22);
INSERT INTO `t_role_menu` VALUES (1, 64);
INSERT INTO `t_role_menu` VALUES (1, 65);
INSERT INTO `t_role_menu` VALUES (1, 66);
INSERT INTO `t_role_menu` VALUES (1, 67);
INSERT INTO `t_role_menu` VALUES (1, 2);
INSERT INTO `t_role_menu` VALUES (1, 8);
INSERT INTO `t_role_menu` VALUES (1, 23);
INSERT INTO `t_role_menu` VALUES (1, 10);
INSERT INTO `t_role_menu` VALUES (1, 24);
INSERT INTO `t_role_menu` VALUES (1, 113);
INSERT INTO `t_role_menu` VALUES (1, 121);
INSERT INTO `t_role_menu` VALUES (1, 122);
INSERT INTO `t_role_menu` VALUES (1, 124);
INSERT INTO `t_role_menu` VALUES (1, 123);
INSERT INTO `t_role_menu` VALUES (1, 125);
INSERT INTO `t_role_menu` VALUES (1, 101);
INSERT INTO `t_role_menu` VALUES (1, 102);
INSERT INTO `t_role_menu` VALUES (1, 103);
INSERT INTO `t_role_menu` VALUES (1, 104);
INSERT INTO `t_role_menu` VALUES (1, 105);
INSERT INTO `t_role_menu` VALUES (1, 106);
INSERT INTO `t_role_menu` VALUES (1, 107);
INSERT INTO `t_role_menu` VALUES (1, 108);
INSERT INTO `t_role_menu` VALUES (1, 109);
INSERT INTO `t_role_menu` VALUES (1, 110);
INSERT INTO `t_role_menu` VALUES (1, 58);
INSERT INTO `t_role_menu` VALUES (1, 59);
INSERT INTO `t_role_menu` VALUES (1, 61);
INSERT INTO `t_role_menu` VALUES (1, 81);
INSERT INTO `t_role_menu` VALUES (1, 82);
INSERT INTO `t_role_menu` VALUES (1, 83);
INSERT INTO `t_role_menu` VALUES (1, 127);
INSERT INTO `t_role_menu` VALUES (1, 128);
INSERT INTO `t_role_menu` VALUES (1, 129);
INSERT INTO `t_role_menu` VALUES (1, 130);
INSERT INTO `t_role_menu` VALUES (1, 135);
INSERT INTO `t_role_menu` VALUES (1, 131);
INSERT INTO `t_role_menu` VALUES (1, 132);
INSERT INTO `t_role_menu` VALUES (1, 133);
INSERT INTO `t_role_menu` VALUES (1, 134);
INSERT INTO `t_role_menu` VALUES (1, 136);
INSERT INTO `t_role_menu` VALUES (1, 137);
INSERT INTO `t_role_menu` VALUES (1, 138);
INSERT INTO `t_role_menu` VALUES (72, 1);
INSERT INTO `t_role_menu` VALUES (72, 3);
INSERT INTO `t_role_menu` VALUES (72, 4);
INSERT INTO `t_role_menu` VALUES (72, 5);
INSERT INTO `t_role_menu` VALUES (72, 6);
INSERT INTO `t_role_menu` VALUES (72, 64);
INSERT INTO `t_role_menu` VALUES (72, 2);
INSERT INTO `t_role_menu` VALUES (72, 8);
INSERT INTO `t_role_menu` VALUES (72, 10);
INSERT INTO `t_role_menu` VALUES (72, 113);
INSERT INTO `t_role_menu` VALUES (72, 121);
INSERT INTO `t_role_menu` VALUES (72, 122);
INSERT INTO `t_role_menu` VALUES (72, 124);
INSERT INTO `t_role_menu` VALUES (72, 123);
INSERT INTO `t_role_menu` VALUES (72, 127);
INSERT INTO `t_role_menu` VALUES (72, 101);
INSERT INTO `t_role_menu` VALUES (72, 102);
INSERT INTO `t_role_menu` VALUES (72, 109);
INSERT INTO `t_role_menu` VALUES (72, 58);
INSERT INTO `t_role_menu` VALUES (72, 59);
INSERT INTO `t_role_menu` VALUES (72, 61);
INSERT INTO `t_role_menu` VALUES (72, 81);
INSERT INTO `t_role_menu` VALUES (72, 82);
INSERT INTO `t_role_menu` VALUES (72, 83);
INSERT INTO `t_role_menu` VALUES (72, 128);
INSERT INTO `t_role_menu` VALUES (72, 129);
INSERT INTO `t_role_menu` VALUES (2, 3);
INSERT INTO `t_role_menu` VALUES (2, 1);
INSERT INTO `t_role_menu` VALUES (2, 4);
INSERT INTO `t_role_menu` VALUES (2, 5);
INSERT INTO `t_role_menu` VALUES (2, 6);
INSERT INTO `t_role_menu` VALUES (2, 64);
INSERT INTO `t_role_menu` VALUES (2, 2);
INSERT INTO `t_role_menu` VALUES (2, 8);
INSERT INTO `t_role_menu` VALUES (2, 10);
INSERT INTO `t_role_menu` VALUES (2, 113);
INSERT INTO `t_role_menu` VALUES (2, 121);
INSERT INTO `t_role_menu` VALUES (2, 122);
INSERT INTO `t_role_menu` VALUES (2, 124);
INSERT INTO `t_role_menu` VALUES (2, 123);
INSERT INTO `t_role_menu` VALUES (2, 125);
INSERT INTO `t_role_menu` VALUES (2, 101);
INSERT INTO `t_role_menu` VALUES (2, 102);
INSERT INTO `t_role_menu` VALUES (2, 109);
INSERT INTO `t_role_menu` VALUES (2, 58);
INSERT INTO `t_role_menu` VALUES (2, 59);
INSERT INTO `t_role_menu` VALUES (2, 61);
INSERT INTO `t_role_menu` VALUES (2, 81);
INSERT INTO `t_role_menu` VALUES (2, 82);
INSERT INTO `t_role_menu` VALUES (2, 83);
INSERT INTO `t_role_menu` VALUES (2, 127);
INSERT INTO `t_role_menu` VALUES (2, 128);
INSERT INTO `t_role_menu` VALUES (2, 129);
INSERT INTO `t_role_menu` VALUES (2, 130);
INSERT INTO `t_role_menu` VALUES (2, 14);
INSERT INTO `t_role_menu` VALUES (2, 17);
INSERT INTO `t_role_menu` VALUES (2, 132);
INSERT INTO `t_role_menu` VALUES (2, 20);
INSERT INTO `t_role_menu` VALUES (2, 133);
INSERT INTO `t_role_menu` VALUES (2, 65);
INSERT INTO `t_role_menu` VALUES (2, 134);
INSERT INTO `t_role_menu` VALUES (2, 136);
INSERT INTO `t_role_menu` VALUES (2, 103);
INSERT INTO `t_role_menu` VALUES (2, 137);
INSERT INTO `t_role_menu` VALUES (2, 138);
INSERT INTO `t_role_menu` VALUES (2, 131);
INSERT INTO `t_role_menu` VALUES (74, 140);
INSERT INTO `t_role_menu` VALUES (74, 152);
INSERT INTO `t_role_menu` VALUES (74, 153);
INSERT INTO `t_role_menu` VALUES (76, 141);
INSERT INTO `t_role_menu` VALUES (76, 154);
INSERT INTO `t_role_menu` VALUES (76, 155);
INSERT INTO `t_role_menu` VALUES (76, 157);
INSERT INTO `t_role_menu` VALUES (76, 168);
INSERT INTO `t_role_menu` VALUES (75, 139);
INSERT INTO `t_role_menu` VALUES (75, 142);
INSERT INTO `t_role_menu` VALUES (75, 143);
INSERT INTO `t_role_menu` VALUES (75, 144);
INSERT INTO `t_role_menu` VALUES (75, 145);
INSERT INTO `t_role_menu` VALUES (75, 146);
INSERT INTO `t_role_menu` VALUES (75, 147);
INSERT INTO `t_role_menu` VALUES (75, 148);
INSERT INTO `t_role_menu` VALUES (75, 150);
INSERT INTO `t_role_menu` VALUES (75, 149);
INSERT INTO `t_role_menu` VALUES (75, 156);
INSERT INTO `t_role_menu` VALUES (75, 159);
INSERT INTO `t_role_menu` VALUES (75, 160);
INSERT INTO `t_role_menu` VALUES (75, 161);
INSERT INTO `t_role_menu` VALUES (75, 158);
INSERT INTO `t_role_menu` VALUES (75, 162);
INSERT INTO `t_role_menu` VALUES (75, 163);
INSERT INTO `t_role_menu` VALUES (75, 164);
INSERT INTO `t_role_menu` VALUES (75, 165);
INSERT INTO `t_role_menu` VALUES (75, 166);
INSERT INTO `t_role_menu` VALUES (75, 167);
INSERT INTO `t_role_menu` VALUES (75, 169);
INSERT INTO `t_role_menu` VALUES (75, 170);
INSERT INTO `t_role_menu` VALUES (75, 171);

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`  (
  `USER_ID` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `USERNAME` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `PASSWORD` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `DEPT_ID` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `EMAIL` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `MOBILE` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `STATUS` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '状态 0锁定 1有效',
  `CREATE_TIME` datetime NOT NULL COMMENT '创建时间',
  `MODIFY_TIME` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `LAST_LOGIN_TIME` datetime NULL DEFAULT NULL COMMENT '最近访问时间',
  `SSEX` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别 0男 1女 2保密',
  `DESCRIPTION` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '描述',
  `AVATAR` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户头像',
  `IMAGES` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`USER_ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES (1, 'mrbird', '94f860c4bbfeb2f49c84e321fdda4b07', 1, 'mrbird123@hotmail.com', '13455533233', '1', '2017-12-27 15:47:19', '2019-01-17 02:34:19', '2025-11-09 22:16:48', '2', '我是帅比作者。', 'ubnKSIfAJTxIgXOKlciN.png', NULL);
INSERT INTO `t_user` VALUES (2, 'scott', '7b44a5363e3fd52435beb472e1d2b91f0', 6, 'scott@qq.com', '15134627380', '1', '2017-12-29 16:16:39', '2019-01-18 00:59:09', '2019-01-28 01:54:09', '0', '我是scott，嗯嗯', 'jZUIxmJycoymBprLOUbT.png', NULL);
INSERT INTO `t_user` VALUES (12, 'jack', '552649f10640385d0728a80a4242893e0', 6, 'jack@hotmail.com', NULL, '1', '2019-01-23 07:34:05', '2022-11-19 17:10:31', '2022-11-19 17:13:24', '0', NULL, 'default.jpg', NULL);
INSERT INTO `t_user` VALUES (13, 'caigou', 'f4c466b824e1ffdbd38271d52e363a93', NULL, NULL, NULL, '1', '2022-03-20 21:06:30', NULL, '2025-05-03 21:28:46', '2', NULL, 'default.jpg', NULL);
INSERT INTO `t_user` VALUES (14, 'admin', '3ee4a28b103216fa2d140d1979297910', -1, NULL, NULL, '1', '2022-03-20 21:06:41', NULL, '2025-11-09 23:25:20', '2', NULL, 'default.jpg', NULL);
INSERT INTO `t_user` VALUES (15, 'lisi', 'c1ba81890300985c8761acad4a9b260e', NULL, NULL, NULL, '1', '2022-03-22 22:04:19', NULL, '2024-12-22 09:11:31', '2', '注册用户', 'default.jpg', NULL);
INSERT INTO `t_user` VALUES (16, 'PR-1720318938881', '39c3eb777d51f3c9356ce3ba2f5c0f35', NULL, NULL, NULL, '1', '2024-07-07 10:22:19', NULL, '2024-07-07 22:08:00', '2', '注册用户', 'default.jpg', NULL);

-- ----------------------------
-- Table structure for t_user_config
-- ----------------------------
DROP TABLE IF EXISTS `t_user_config`;
CREATE TABLE `t_user_config`  (
  `USER_ID` bigint NOT NULL COMMENT '用户ID',
  `THEME` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '系统主题 dark暗色风格，light明亮风格',
  `LAYOUT` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '系统布局 side侧边栏，head顶部栏',
  `MULTI_PAGE` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '页面风格 1多标签页 0单页',
  `FIX_SIDERBAR` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '页面滚动是否固定侧边栏 1固定 0不固定',
  `FIX_HEADER` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '页面滚动是否固定顶栏 1固定 0不固定',
  `COLOR` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '主题颜色 RGB值',
  PRIMARY KEY (`USER_ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_user_config
-- ----------------------------
INSERT INTO `t_user_config` VALUES (1, 'light', 'side', '1', '1', '1', 'rgb(24, 144, 255)');
INSERT INTO `t_user_config` VALUES (2, 'light', 'head', '0', '1', '1', 'rgb(24, 144, 255)');
INSERT INTO `t_user_config` VALUES (12, 'dark', 'side', '1', '1', '1', 'rgb(66, 185, 131)');
INSERT INTO `t_user_config` VALUES (13, 'dark', 'head', '0', '1', '1', 'rgb(24, 144, 255)');
INSERT INTO `t_user_config` VALUES (14, 'dark', 'side', '0', '1', '1', 'rgb(24, 144, 255)');
INSERT INTO `t_user_config` VALUES (15, 'dark', 'side', '0', '1', '1', 'rgb(66, 185, 131)');
INSERT INTO `t_user_config` VALUES (16, 'light', 'head', '0', '1', '1', 'rgb(66, 185, 131)');

-- ----------------------------
-- Table structure for t_user_role
-- ----------------------------
DROP TABLE IF EXISTS `t_user_role`;
CREATE TABLE `t_user_role`  (
  `USER_ID` bigint NOT NULL COMMENT '用户ID',
  `ROLE_ID` bigint NOT NULL COMMENT '角色ID'
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户角色' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_user_role
-- ----------------------------
INSERT INTO `t_user_role` VALUES (1, 1);
INSERT INTO `t_user_role` VALUES (2, 2);
INSERT INTO `t_user_role` VALUES (13, 76);
INSERT INTO `t_user_role` VALUES (14, 75);
INSERT INTO `t_user_role` VALUES (15, 74);
INSERT INTO `t_user_role` VALUES (12, 74);
INSERT INTO `t_user_role` VALUES (16, 74);

-- ----------------------------
-- Table structure for unit_info
-- ----------------------------
DROP TABLE IF EXISTS `unit_info`;
CREATE TABLE `unit_info`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '单位编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '单位名称',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '计量单位' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of unit_info
-- ----------------------------
INSERT INTO `unit_info` VALUES (2, 'UN-1719841815731', '个', '2024-07-01 21:50:15');
INSERT INTO `unit_info` VALUES (3, 'UN-1719841819925', '卷', '2024-07-01 21:50:19');
INSERT INTO `unit_info` VALUES (4, 'UN-1719841824892', '台', '2024-07-01 21:50:24');

SET FOREIGN_KEY_CHECKS = 1;
