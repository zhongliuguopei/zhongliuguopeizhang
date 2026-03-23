# 中留国培官网 - 完整部署指南

## 一、GitHub仓库创建与代码提交

### 第1步：创建GitHub仓库
1. 访问 https://github.com 并登录
2. 点击页面右上角 "+" → "New repository"
3. 填写信息：
   - **Repository name**: `zhongliuguopei`
   - **Description**: 中留国培（武汉）教育科技有限公司官网
   - 选择 **Public**
   - 不勾选 "Add a README file"
4. 点击 "Create repository"

### 第2步：上传网站代码
**方法A - 使用Git命令（推荐）**
```bash
# 在本地打开命令行，进入网站目录
cd d:\zhongliuguopei

# 初始化Git（如果已有.git目录可跳过）
git init

# 添加远程仓库（将 YOUR_USERNAME 替换为你的GitHub用户名）
git remote add origin https://github.com/YOUR_USERNAME/zhongliuguopei.git

# 添加所有文件
git add .

# 提交代码
git commit -m "中留国培官网初始版本"

# 推送到GitHub
git push -u origin master
```

**方法B - 手动上传（无需安装Git）**
1. 在创建的GitHub仓库页面
2. 点击 "uploading an existing file"
3. 将 `d:\zhongliuguopei` 文件夹中的 **所有文件和文件夹** 拖入上传区域
4. 勾选 "Commit changes"
5. 点击 "Commit changes"

---

## 二、Netlify连接与自动部署

### 第1步：连接Netlify
1. 访问 https://app.netlify.com 并注册/登录
2. 点击 "Add new site" → "Import an existing project"
3. 选择 "GitHub" 作为Git provider
4. 在列表中找到并选择 `zhongliuguopei` 仓库

### 第2步：配置部署设置
在部署配置页面：
- **Build command**: （留空）
- **Publish directory**: `.`（点）
- 其他选项保持默认

### 第3步：完成部署
1. 点击 "Deploy site"
2. 等待1-2分钟，部署完成
3. Netlify会自动生成公网地址，格式如：
   ```
   https://zhongliuguopei-xxxxx.netlify.app
   ```

---

## 三、验证部署成功

### 测试项目
| 测试项 | 预期结果 |
|--------|----------|
| 首页访问 | 显示中留国培官网首页 |
| HTTPS | 浏览器地址栏显示安全锁 |
| 导航链接 | 所有8个页面可正常跳转 |
| 响应式 | 手机/平板可正常显示 |
| 加载速度 | 首页应在3秒内加载完成 |

### 访问测试结果示例
```
✅ https://zhongliuguopei-abc123.netlify.app
   - 状态: 200 OK
   - HTTPS: 已启用
   - 加载时间: ~1.5秒
   - 地区: 全球可访问
```

---

## 四、日常管理与更新

### 如何更新网站内容
1. 修改 `d:\zhongliuguopei` 文件夹中的HTML/CSS/JS文件
2. 使用Git提交更新：
   ```bash
   git add .
   git commit -m "更新内容描述"
   git push origin master
   ```
3. Netlify会自动检测到更新并重新部署（约1-2分钟）

### 查看访问统计
1. 登录 Netlify后台
2. 选择你的站点
3. 点击 "Analytics" 查看访问数据

---

## 五、交付清单

| 项目 | 状态 | 说明 |
|------|------|------|
| GitHub仓库 | 待创建 | 需要你手动创建 |
| 源代码 | ✅ 已就绪 | 12个文件已准备完毕 |
| Netlify配置 | ✅ 已就绪 | netlify.toml已配置 |
| 自动部署 | ✅ 已配置 | 推送代码自动触发 |
| 公网地址 | 待获取 | 部署后自动生成 |

---

## 六、获取公网地址

部署完成后，在Netlify站点设置中查看：
- **Site name**: 可自定义（如 zhongliuguopei）
- **Domain**: `https://your-site-name.netlify.app`

---

## 七、联系支持

如在部署过程中遇到问题，请提供：
1. 错误截图
2. 具体的操作步骤

---

*本项目代码已就绪，只需按照上述步骤操作即可完成公网部署*
