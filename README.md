# HFSS 15.0 圆极化天线设计项目

本项目包含一个完整的 HFSS 15.0 VBScript，用于设计工作在 2.45 GHz 的圆极化微带贴片天线。

## 文件说明

- **circular_polarized_antenna_2.45GHz.vbs** - HFSS VBScript 主脚本文件（可直接运行）
- **antenna_parameters.md** - 天线设计参数详细技术文档
- **HFSS_README.md** - 脚本使用说明和仿真指南

## 快速开始

1. 安装并启动 ANSOFT HFSS 15.0
2. 点击菜单：**Tools → Run Script**
3. 选择 `circular_polarized_antenna_2.45GHz.vbs`
4. 等待脚本自动创建完整的天线模型

详细使用说明请参阅 [HFSS_README.md](HFSS_README.md)

## 天线特性

- **设计频率**：2.45 GHz (ISM频段)
- **天线类型**：角切正方形微带贴片天线
- **极化方式**：圆极化 (Circular Polarization)
- **增益**：约 6-7 dBic
- **应用场景**：WiFi、蓝牙、ZigBee 等 2.4 GHz 无线通信

## 技术文档

完整的设计参数、性能指标和理论说明请参考 [antenna_parameters.md](antenna_parameters.md)
