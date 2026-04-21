/*
 Navicat Premium Data Transfer

 Source Server         : 本地mysql8.0.33
 Source Server Type    : MySQL
 Source Server Version : 80033
 Source Host           : localhost:3306
 Source Schema         : springboot94sk3

 Target Server Type    : MySQL
 Target Server Version : 80033
 File Encoding         : 65001

 Date: 09/08/2024 23:02:42
*/

SET NAMES utf8;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '配置文件' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, 'picture1', 'http://localhost:8080/springboot94sk3/upload/picture1.jpg');
INSERT INTO `config` VALUES (2, 'picture2', 'http://localhost:8080/springboot94sk3/upload/picture2.jpg');
INSERT INTO `config` VALUES (3, 'picture3', 'http://localhost:8080/springboot94sk3/upload/picture3.jpg');
INSERT INTO `config` VALUES (6, 'homepage', NULL);

-- ----------------------------
-- Table structure for dingdanxinxi
-- ----------------------------
DROP TABLE IF EXISTS `dingdanxinxi`;
CREATE TABLE `dingdanxinxi`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `zukezhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客账号',
  `zukexingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客姓名',
  `fangwubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋编号',
  `fangwumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋名称',
  `fangwudizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋地址',
  `zulinjiage` int(0) NULL DEFAULT NULL COMMENT '租赁价格',
  `ruzhuriqi` datetime(0) NULL DEFAULT NULL COMMENT '入住日期',
  `beizhu` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '备注',
  `lianxidianhua` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `wuzhuzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主账号',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  `ispay` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '未支付' COMMENT '是否支付',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dingdanxinxi
-- ----------------------------
INSERT INTO `dingdanxinxi` VALUES (51, '2021-05-02 12:01:25', '租客账号1', '租客姓名1', '房屋编号1', '房屋名称1', '房屋地址1', 1, '2021-05-02 12:01:25', '备注1', '13823888881', '屋主账号1', '是', '', '未支付');
INSERT INTO `dingdanxinxi` VALUES (52, '2021-05-02 12:01:25', '租客账号2', '租客姓名2', '房屋编号2', '房屋名称2', '房屋地址2', 2, '2021-05-02 12:01:25', '备注2', '13823888882', '屋主账号2', '是', '', '未支付');
INSERT INTO `dingdanxinxi` VALUES (53, '2021-05-02 12:01:25', '租客账号3', '租客姓名3', '房屋编号3', '房屋名称3', '房屋地址3', 3, '2021-05-02 12:01:25', '备注3', '13823888883', '屋主账号3', '是', '', '未支付');
INSERT INTO `dingdanxinxi` VALUES (54, '2021-05-02 12:01:25', '租客账号4', '租客姓名4', '房屋编号4', '房屋名称4', '房屋地址4', 4, '2021-05-02 12:01:25', '备注4', '13823888884', '屋主账号4', '是', '', '未支付');
INSERT INTO `dingdanxinxi` VALUES (55, '2021-05-02 12:01:25', '租客账号5', '租客姓名5', '房屋编号5', '房屋名称5', '房屋地址5', 5, '2021-05-02 12:01:25', '备注5', '13823888885', '屋主账号5', '是', '', '未支付');
INSERT INTO `dingdanxinxi` VALUES (56, '2021-05-02 12:01:25', '租客账号6', '租客姓名6', '房屋编号6', '房屋名称6', '房屋地址6', 6, '2021-05-02 12:01:25', '备注6', '13823888886', '屋主账号6', '是', '', '未支付');

-- ----------------------------
-- Table structure for discussfangyuanxinxi
-- ----------------------------
DROP TABLE IF EXISTS `discussfangyuanxinxi`;
CREATE TABLE `discussfangyuanxinxi`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `refid` bigint(0) NOT NULL COMMENT '关联表id',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `nickname` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '评论内容',
  `reply` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '回复内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 137 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '房源信息评论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of discussfangyuanxinxi
-- ----------------------------
INSERT INTO `discussfangyuanxinxi` VALUES (131, '2021-05-02 12:01:25', 1, 1, '用户名1', '评论内容1', '回复内容1');
INSERT INTO `discussfangyuanxinxi` VALUES (132, '2021-05-02 12:01:25', 2, 2, '用户名2', '评论内容2', '回复内容2');
INSERT INTO `discussfangyuanxinxi` VALUES (133, '2021-05-02 12:01:25', 3, 3, '用户名3', '评论内容3', '回复内容3');
INSERT INTO `discussfangyuanxinxi` VALUES (134, '2021-05-02 12:01:25', 4, 4, '用户名4', '评论内容4', '回复内容4');
INSERT INTO `discussfangyuanxinxi` VALUES (135, '2021-05-02 12:01:25', 5, 5, '用户名5', '评论内容5', '回复内容5');
INSERT INTO `discussfangyuanxinxi` VALUES (136, '2021-05-02 12:01:25', 6, 6, '用户名6', '评论内容6', '回复内容6');

-- ----------------------------
-- Table structure for fangyuanxinxi
-- ----------------------------
DROP TABLE IF EXISTS `fangyuanxinxi`;
CREATE TABLE `fangyuanxinxi`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `fangwubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋编号',
  `fangwumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋名称',
  `fangwudizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋地址',
  `fangwuzhuangtai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋状态',
  `fangwutedian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋特点',
  `fangwujieshao` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '房屋介绍',
  `chengjiaoliang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '成交量',
  `zulinjiage` int(0) NULL DEFAULT NULL COMMENT '租赁价格',
  `xiangqing` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '详情',
  `fangwuzhaopian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋照片',
  `wuzhuzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主账号',
  `wuzhuxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主姓名',
  `lianxidianhua` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  `thumbsupnum` int(0) NULL DEFAULT 0 COMMENT '赞',
  `crazilynum` int(0) NULL DEFAULT 0 COMMENT '踩',
  `clicktime` datetime(0) NULL DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(0) NULL DEFAULT 0 COMMENT '点击次数',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `fangwubianhao`(`fangwubianhao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '房源信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of fangyuanxinxi
-- ----------------------------
INSERT INTO `fangyuanxinxi` VALUES (31, '2021-05-02 12:01:25', '房屋编号1', '房屋名称1', '房屋地址1', '未出租', '房屋特点1', '房屋介绍1', '成交量1', 1, '<p>详情1</p>', 'http://localhost:8080/springboot94sk3/upload/fangyuanxinxi_fangwuzhaopian1.jpg', '屋主账号1', '屋主姓名1', '13823888881', '是', '', 1, 1, '2024-08-09 23:01:37', 6);
INSERT INTO `fangyuanxinxi` VALUES (32, '2021-05-02 12:01:25', '房屋编号2', '房屋名称2', '房屋地址2', '已出租', '房屋特点2', '房屋介绍2', '成交量2', 2, '详情2', 'http://localhost:8080/springboot94sk3/upload/fangyuanxinxi_fangwuzhaopian2.jpg', '屋主账号2', '屋主姓名2', '13823888882', '是', '', 2, 2, '2024-08-09 22:56:43', 3);
INSERT INTO `fangyuanxinxi` VALUES (33, '2021-05-02 12:01:25', '房屋编号3', '房屋名称3', '房屋地址3', '已出租', '房屋特点3', '房屋介绍3', '成交量3', 3, '详情3', 'http://localhost:8080/springboot94sk3/upload/fangyuanxinxi_fangwuzhaopian3.jpg', '屋主账号3', '屋主姓名3', '13823888883', '是', '', 3, 3, '2024-08-09 22:56:48', 4);
INSERT INTO `fangyuanxinxi` VALUES (34, '2021-05-02 12:01:25', '房屋编号4', '房屋名称4', '房屋地址4', '已出租', '房屋特点4', '房屋介绍4', '成交量4', 4, '详情4', 'http://localhost:8080/springboot94sk3/upload/fangyuanxinxi_fangwuzhaopian4.jpg', '屋主账号4', '屋主姓名4', '13823888884', '是', '', 4, 4, '2021-05-02 12:01:25', 4);
INSERT INTO `fangyuanxinxi` VALUES (35, '2021-05-02 12:01:25', '房屋编号5', '房屋名称5', '房屋地址5', '已出租', '房屋特点5', '房屋介绍5', '成交量5', 5, '详情5', 'http://localhost:8080/springboot94sk3/upload/fangyuanxinxi_fangwuzhaopian5.jpg', '屋主账号5', '屋主姓名5', '13823888885', '是', '', 5, 5, '2024-08-09 23:01:31', 6);
INSERT INTO `fangyuanxinxi` VALUES (36, '2021-05-02 12:01:25', '房屋编号6', '房屋名称6', '房屋地址6', '已出租', '房屋特点6', '房屋介绍6', '成交量6', 6, '详情6', 'http://localhost:8080/springboot94sk3/upload/fangyuanxinxi_fangwuzhaopian6.jpg', '屋主账号6', '屋主姓名6', '13823888886', '是', '', 6, 6, '2024-08-09 23:01:27', 8);

-- ----------------------------
-- Table structure for messages
-- ----------------------------
DROP TABLE IF EXISTS `messages`;
CREATE TABLE `messages`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `userid` bigint(0) NOT NULL COMMENT '留言人id',
  `username` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '留言内容',
  `reply` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '回复内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 127 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '留言板' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of messages
-- ----------------------------
INSERT INTO `messages` VALUES (121, '2021-05-02 12:01:25', 1, '用户名1', '留言内容1', '回复内容1');
INSERT INTO `messages` VALUES (122, '2021-05-02 12:01:25', 2, '用户名2', '留言内容2', '回复内容2');
INSERT INTO `messages` VALUES (123, '2021-05-02 12:01:25', 3, '用户名3', '留言内容3', '回复内容3');
INSERT INTO `messages` VALUES (124, '2021-05-02 12:01:25', 4, '用户名4', '留言内容4', '回复内容4');
INSERT INTO `messages` VALUES (125, '2021-05-02 12:01:25', 5, '用户名5', '留言内容5', '回复内容5');
INSERT INTO `messages` VALUES (126, '2021-05-02 12:01:25', 6, '用户名6', '留言内容6', '回复内容6');

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `title` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '标题',
  `introduction` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '简介',
  `picture` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '图片',
  `content` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 117 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '房屋资讯' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES (111, '2021-05-02 12:01:25', '标题1', '简介1', 'http://localhost:8080/springboot94sk3/upload/news_picture1.jpg', '内容1');
INSERT INTO `news` VALUES (112, '2021-05-02 12:01:25', '标题2', '简介2', 'http://localhost:8080/springboot94sk3/upload/news_picture2.jpg', '内容2');
INSERT INTO `news` VALUES (113, '2021-05-02 12:01:25', '标题3', '简介3', 'http://localhost:8080/springboot94sk3/upload/news_picture3.jpg', '内容3');
INSERT INTO `news` VALUES (114, '2021-05-02 12:01:25', '标题4', '简介4', 'http://localhost:8080/springboot94sk3/upload/news_picture4.jpg', '内容4');
INSERT INTO `news` VALUES (115, '2021-05-02 12:01:25', '标题5', '简介5', 'http://localhost:8080/springboot94sk3/upload/news_picture5.jpg', '内容5');
INSERT INTO `news` VALUES (116, '2021-05-02 12:01:25', '标题6', '简介6', 'http://localhost:8080/springboot94sk3/upload/news_picture6.jpg', '内容6');

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `refid` bigint(0) NULL DEFAULT NULL COMMENT '收藏id',
  `tablename` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收藏名称',
  `picture` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收藏图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of storeup
-- ----------------------------

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(0) NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '新增时间',
  `expiratedtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'token表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 1, 'abo', 'users', '管理员', 'fk3bowvrkjysv5w1my4ye8c61adjhbe0', '2024-08-09 22:42:55', '2024-08-09 23:57:15');
INSERT INTO `token` VALUES (2, 11, '租客1', 'zuke', '租客', 'q031mjahkfs4diqueo0z6w986ikx75gd', '2024-08-09 22:56:18', '2024-08-10 00:01:27');
INSERT INTO `token` VALUES (4, 21, '屋主账号1', 'wuzhu', '屋主', 'hpykpyei922m1ophehchq7fxiz2ma91n', '2024-08-09 23:00:26', '2024-08-10 00:00:26');

-- ----------------------------
-- Table structure for tongzhigonggao
-- ----------------------------
DROP TABLE IF EXISTS `tongzhigonggao`;
CREATE TABLE `tongzhigonggao`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `biaoti` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `neirong` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `faburen` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '发布人',
  `faburiqi` date NULL DEFAULT NULL COMMENT '发布日期',
  `tupian` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '通知公告' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tongzhigonggao
-- ----------------------------
INSERT INTO `tongzhigonggao` VALUES (91, '2021-05-02 12:01:25', '标题1', '内容1', '发布人1', '2021-05-02', 'http://localhost:8080/springboot94sk3/upload/tongzhigonggao_tupian1.jpg');
INSERT INTO `tongzhigonggao` VALUES (92, '2021-05-02 12:01:25', '标题2', '内容2', '发布人2', '2021-05-02', 'http://localhost:8080/springboot94sk3/upload/tongzhigonggao_tupian2.jpg');
INSERT INTO `tongzhigonggao` VALUES (93, '2021-05-02 12:01:25', '标题3', '内容3', '发布人3', '2021-05-02', 'http://localhost:8080/springboot94sk3/upload/tongzhigonggao_tupian3.jpg');
INSERT INTO `tongzhigonggao` VALUES (94, '2021-05-02 12:01:25', '标题4', '内容4', '发布人4', '2021-05-02', 'http://localhost:8080/springboot94sk3/upload/tongzhigonggao_tupian4.jpg');
INSERT INTO `tongzhigonggao` VALUES (95, '2021-05-02 12:01:25', '标题5', '内容5', '发布人5', '2021-05-02', 'http://localhost:8080/springboot94sk3/upload/tongzhigonggao_tupian5.jpg');
INSERT INTO `tongzhigonggao` VALUES (96, '2021-05-02 12:01:25', '标题6', '内容6', '发布人6', '2021-05-02', 'http://localhost:8080/springboot94sk3/upload/tongzhigonggao_tupian6.jpg');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'abo', 'abo', '管理员', '2021-05-02 12:01:25');

-- ----------------------------
-- Table structure for wuzhu
-- ----------------------------
DROP TABLE IF EXISTS `wuzhu`;
CREATE TABLE `wuzhu`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `wuzhuzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '屋主账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `wuzhuxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '屋主姓名',
  `fangwumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋名称',
  `xingbie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `youxiang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `shenfenzheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '身份证',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `wuzhuzhanghao`(`wuzhuzhanghao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 27 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '屋主' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wuzhu
-- ----------------------------
INSERT INTO `wuzhu` VALUES (21, '2021-05-02 12:01:25', '屋主账号1', '123456', '屋主姓名1', '房屋名称1', '男', '13823888881', '773890001@qq.com', '440300199101010001');
INSERT INTO `wuzhu` VALUES (22, '2021-05-02 12:01:25', '屋主账号2', '123456', '屋主姓名2', '房屋名称2', '男', '13823888882', '773890002@qq.com', '440300199202020002');
INSERT INTO `wuzhu` VALUES (23, '2021-05-02 12:01:25', '屋主账号3', '123456', '屋主姓名3', '房屋名称3', '男', '13823888883', '773890003@qq.com', '440300199303030003');
INSERT INTO `wuzhu` VALUES (24, '2021-05-02 12:01:25', '屋主账号4', '123456', '屋主姓名4', '房屋名称4', '男', '13823888884', '773890004@qq.com', '440300199404040004');
INSERT INTO `wuzhu` VALUES (25, '2021-05-02 12:01:25', '屋主账号5', '123456', '屋主姓名5', '房屋名称5', '男', '13823888885', '773890005@qq.com', '440300199505050005');
INSERT INTO `wuzhu` VALUES (26, '2021-05-02 12:01:25', '屋主账号6', '123456', '屋主姓名6', '房屋名称6', '男', '13823888886', '773890006@qq.com', '440300199606060006');

-- ----------------------------
-- Table structure for wuzhuhuifu
-- ----------------------------
DROP TABLE IF EXISTS `wuzhuhuifu`;
CREATE TABLE `wuzhuhuifu`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `zukezhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客账号',
  `zukexingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客姓名',
  `fangwubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋编号',
  `fangwumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋名称',
  `huifuneirong` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '回复内容',
  `huifushijian` date NULL DEFAULT NULL COMMENT '回复时间',
  `wuzhuxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主姓名',
  `wuzhuzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主账号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 77 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '屋主回复' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wuzhuhuifu
-- ----------------------------
INSERT INTO `wuzhuhuifu` VALUES (71, '2021-05-02 12:01:25', '租客账号1', '租客姓名1', '房屋编号1', '房屋名称1', '回复内容1', '2021-05-02', '屋主姓名1', '屋主账号1');
INSERT INTO `wuzhuhuifu` VALUES (72, '2021-05-02 12:01:25', '租客账号2', '租客姓名2', '房屋编号2', '房屋名称2', '回复内容2', '2021-05-02', '屋主姓名2', '屋主账号2');
INSERT INTO `wuzhuhuifu` VALUES (73, '2021-05-02 12:01:25', '租客账号3', '租客姓名3', '房屋编号3', '房屋名称3', '回复内容3', '2021-05-02', '屋主姓名3', '屋主账号3');
INSERT INTO `wuzhuhuifu` VALUES (74, '2021-05-02 12:01:25', '租客账号4', '租客姓名4', '房屋编号4', '房屋名称4', '回复内容4', '2021-05-02', '屋主姓名4', '屋主账号4');
INSERT INTO `wuzhuhuifu` VALUES (75, '2021-05-02 12:01:25', '租客账号5', '租客姓名5', '房屋编号5', '房屋名称5', '回复内容5', '2021-05-02', '屋主姓名5', '屋主账号5');
INSERT INTO `wuzhuhuifu` VALUES (76, '2021-05-02 12:01:25', '租客账号6', '租客姓名6', '房屋编号6', '房屋名称6', '回复内容6', '2021-05-02', '屋主姓名6', '屋主账号6');

-- ----------------------------
-- Table structure for wuzhushensu
-- ----------------------------
DROP TABLE IF EXISTS `wuzhushensu`;
CREATE TABLE `wuzhushensu`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `zukezhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客账号',
  `zukexingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客姓名',
  `fangwubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋编号',
  `fangwumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋名称',
  `shensuneirong` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '申诉内容',
  `shensuzhuangtai` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '申诉状态',
  `shensushijian` date NULL DEFAULT NULL COMMENT '申诉时间',
  `wuzhuzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主账号',
  `wuzhuxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主姓名',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 87 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '屋主申诉' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wuzhushensu
-- ----------------------------
INSERT INTO `wuzhushensu` VALUES (81, '2021-05-02 12:01:25', '租客账号1', '租客姓名1', '房屋编号1', '房屋名称1', '申诉内容1', '申诉中', '2021-05-02', '屋主账号1', '屋主姓名1', '是', '');
INSERT INTO `wuzhushensu` VALUES (82, '2021-05-02 12:01:25', '租客账号2', '租客姓名2', '房屋编号2', '房屋名称2', '申诉内容2', '申诉中', '2021-05-02', '屋主账号2', '屋主姓名2', '是', '');
INSERT INTO `wuzhushensu` VALUES (83, '2021-05-02 12:01:25', '租客账号3', '租客姓名3', '房屋编号3', '房屋名称3', '申诉内容3', '申诉中', '2021-05-02', '屋主账号3', '屋主姓名3', '是', '');
INSERT INTO `wuzhushensu` VALUES (84, '2021-05-02 12:01:25', '租客账号4', '租客姓名4', '房屋编号4', '房屋名称4', '申诉内容4', '申诉中', '2021-05-02', '屋主账号4', '屋主姓名4', '是', '');
INSERT INTO `wuzhushensu` VALUES (85, '2021-05-02 12:01:25', '租客账号5', '租客姓名5', '房屋编号5', '房屋名称5', '申诉内容5', '申诉中', '2021-05-02', '屋主账号5', '屋主姓名5', '是', '');
INSERT INTO `wuzhushensu` VALUES (86, '2021-05-02 12:01:25', '租客账号6', '租客姓名6', '房屋编号6', '房屋名称6', '申诉内容6', '申诉中', '2021-05-02', '屋主账号6', '屋主姓名6', '是', '');

-- ----------------------------
-- Table structure for yuyuekanfang
-- ----------------------------
DROP TABLE IF EXISTS `yuyuekanfang`;
CREATE TABLE `yuyuekanfang`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `wuzhuzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主账号',
  `wuzhuxingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主姓名',
  `fangwubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋编号',
  `fangwumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋名称',
  `fangwudizhi` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋地址',
  `yuyueshijian` datetime(0) NULL DEFAULT NULL COMMENT '预约时间',
  `beizhu` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '备注',
  `zukezhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客账号',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  `sfsh` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '否' COMMENT '是否审核',
  `shhf` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 47 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '预约看房' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yuyuekanfang
-- ----------------------------
INSERT INTO `yuyuekanfang` VALUES (41, '2021-05-02 12:01:25', '屋主账号1', '屋主姓名1', '房屋编号1', '房屋名称1', '房屋地址1', '2021-05-02 12:01:25', '备注1', '租客账号1', '手机1', '是', '');
INSERT INTO `yuyuekanfang` VALUES (42, '2021-05-02 12:01:25', '屋主账号2', '屋主姓名2', '房屋编号2', '房屋名称2', '房屋地址2', '2021-05-02 12:01:25', '备注2', '租客账号2', '手机2', '是', '');
INSERT INTO `yuyuekanfang` VALUES (43, '2021-05-02 12:01:25', '屋主账号3', '屋主姓名3', '房屋编号3', '房屋名称3', '房屋地址3', '2021-05-02 12:01:25', '备注3', '租客账号3', '手机3', '是', '');
INSERT INTO `yuyuekanfang` VALUES (44, '2021-05-02 12:01:25', '屋主账号4', '屋主姓名4', '房屋编号4', '房屋名称4', '房屋地址4', '2021-05-02 12:01:25', '备注4', '租客账号4', '手机4', '是', '');
INSERT INTO `yuyuekanfang` VALUES (45, '2021-05-02 12:01:25', '屋主账号5', '屋主姓名5', '房屋编号5', '房屋名称5', '房屋地址5', '2021-05-02 12:01:25', '备注5', '租客账号5', '手机5', '是', '');
INSERT INTO `yuyuekanfang` VALUES (46, '2021-05-02 12:01:25', '屋主账号6', '屋主姓名6', '房屋编号6', '房屋名称6', '房屋地址6', '2021-05-02 12:01:25', '备注6', '租客账号6', '手机6', '是', '');

-- ----------------------------
-- Table structure for zuke
-- ----------------------------
DROP TABLE IF EXISTS `zuke`;
CREATE TABLE `zuke`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `zukezhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '租客账号',
  `mima` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `zukexingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '租客姓名',
  `xingbie` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `shouji` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机',
  `youxiang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `shenfenzheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '身份证',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `zukezhanghao`(`zukezhanghao`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '租客' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of zuke
-- ----------------------------
INSERT INTO `zuke` VALUES (11, '2021-05-02 12:01:25', '租客1', '123456', '租客姓名1', '男', '13823888881', '773890001@qq.com', '440300199101010001');
INSERT INTO `zuke` VALUES (12, '2021-05-02 12:01:25', '租客2', '123456', '租客姓名2', '男', '13823888882', '773890002@qq.com', '440300199202020002');
INSERT INTO `zuke` VALUES (13, '2021-05-02 12:01:25', '租客3', '123456', '租客姓名3', '男', '13823888883', '773890003@qq.com', '440300199303030003');
INSERT INTO `zuke` VALUES (14, '2021-05-02 12:01:25', '租客4', '123456', '租客姓名4', '男', '13823888884', '773890004@qq.com', '440300199404040004');
INSERT INTO `zuke` VALUES (15, '2021-05-02 12:01:25', '租客5', '123456', '租客姓名5', '男', '13823888885', '773890005@qq.com', '440300199505050005');
INSERT INTO `zuke` VALUES (16, '2021-05-02 12:01:25', '租客6', '123456', '租客姓名6', '男', '13823888886', '773890006@qq.com', '440300199606060006');

-- ----------------------------
-- Table structure for zukepingjia
-- ----------------------------
DROP TABLE IF EXISTS `zukepingjia`;
CREATE TABLE `zukepingjia`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  `wuzhuzhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '屋主账号',
  `fangwubianhao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋编号',
  `fangwumingcheng` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '房屋名称',
  `pingjialeixing` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '评价类型',
  `pingjianeirong` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '评价内容',
  `pingjiashijian` date NULL DEFAULT NULL COMMENT '评价时间',
  `zukezhanghao` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客账号',
  `zukexingming` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '租客姓名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 67 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '租客评价' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of zukepingjia
-- ----------------------------
INSERT INTO `zukepingjia` VALUES (61, '2021-05-02 12:01:25', '屋主账号1', '房屋编号1', '房屋名称1', '好评', '评价内容1', '2021-05-02', '租客账号1', '租客姓名1');
INSERT INTO `zukepingjia` VALUES (62, '2021-05-02 12:01:25', '屋主账号2', '房屋编号2', '房屋名称2', '好评', '评价内容2', '2021-05-02', '租客账号2', '租客姓名2');
INSERT INTO `zukepingjia` VALUES (63, '2021-05-02 12:01:25', '屋主账号3', '房屋编号3', '房屋名称3', '好评', '评价内容3', '2021-05-02', '租客账号3', '租客姓名3');
INSERT INTO `zukepingjia` VALUES (64, '2021-05-02 12:01:25', '屋主账号4', '房屋编号4', '房屋名称4', '好评', '评价内容4', '2021-05-02', '租客账号4', '租客姓名4');
INSERT INTO `zukepingjia` VALUES (65, '2021-05-02 12:01:25', '屋主账号5', '房屋编号5', '房屋名称5', '好评', '评价内容5', '2021-05-02', '租客账号5', '租客姓名5');
INSERT INTO `zukepingjia` VALUES (66, '2021-05-02 12:01:25', '屋主账号6', '房屋编号6', '房屋名称6', '好评', '评价内容6', '2021-05-02', '租客账号6', '租客姓名6');

SET FOREIGN_KEY_CHECKS = 1;
