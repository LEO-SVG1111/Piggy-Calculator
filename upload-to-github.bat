@echo off
chcp 65001 >nul
echo ========================================
echo   猪场活仔计算器 - GitHub上传脚本
echo ========================================
echo.

if not exist ".git" (
    echo 初始化Git仓库...
    git init
    if %errorlevel% neq 0 (
        echo ERROR: Git命令不可用，请先安装Git
        echo 下载地址: https://git-scm.com/download/win
        pause
        exit /b 1
    )
)

echo 配置Git用户信息...
git config user.name "%USERNAME%"
git config user.email ""
echo 请手动配置邮箱: git config user.email "your-email@example.com"

echo.
echo 添加文件到暂存区...
git add .

echo.
echo 提交代码...
git commit -m "feat: 猪场活仔计算器首次提交"

echo.
echo 请在GitHub上创建仓库，然后执行以下命令:
echo   git remote add origin https://github.com/your-username/your-repo-name.git
echo   git branch -M main
echo   git push -u origin main

echo.
echo 或者使用SSH方式:
echo   git remote add origin git@github.com:your-username/your-repo-name.git
echo   git branch -M main
echo   git push -u origin main

echo.
echo 脚本执行完毕，请按照上方提示完成后续操作。
pause
