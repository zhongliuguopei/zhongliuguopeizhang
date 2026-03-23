@echo off
chcp 65001 >nul
echo ==============================================
echo   中留国培官网 - 自动部署脚本
echo ==============================================
echo.

echo [1/3] 检查 Netlify CLI...
where netlify >nul 2>&1
if %errorlevel% neq 0 (
    echo 未检测到 Netlify CLI，正在安装...
    npm install -g netlify-cli
)
echo Netlify CLI 已就绪
echo.

echo [2/3] 登录 Netlify...
echo 请在浏览器中完成登录授权
netlify login
echo.

echo [3/3] 开始部署...
netlify deploy --prod --dir=.
echo.

echo ==============================================
echo   部署完成！
echo ==============================================
echo.
echo 如果部署成功，您的网站将可以通过以下地址访问：
echo https://calm-tulumba-0dd209.netlify.app
echo.
pause
