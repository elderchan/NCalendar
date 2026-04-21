@echo off
REM ========================================
REM 转换所有文本文件为 Unix/Linux/macOS LF 换行符
REM Windows 批处理文件 (.bat, .cmd) 保持 CRLF
REM ========================================

echo ========================================
echo 转换文件换行符: CRLF -^> LF
echo ========================================
echo.

REM 切换到项目根目录
cd /d "%~dp0"

REM 统计文件数量
set /a count=0

echo 正在转换以下类型的文件:
echo - Gradle 文件 (*.gradle, *.groovy, *.kts)
echo - Java 文件 (*.java)
echo - Kotlin 文件 (*.kt)
echo - XML 文件 (*.xml)
echo - 属性文件 (*.properties)
echo - JSON 文件 (*.json)
echo - YAML 文件 (*.yml, *.yaml)
echo - Markdown 文件 (*.md)
echo - 文本文件 (*.txt)
echo - Web 文件 (*.html, *.css, *.js, *.ts)
echo.

REM 使用 PowerShell 进行换行符转换
powershell -Command "^
$files = Get-ChildItem -Recurse -Include *.gradle,*.groovy,*.kts,*.java,*.kt,*.xml,*.properties,*.json,*.yml,*.yaml,*.md,*.txt,*.html,*.css,*.js,*.ts,*.jsx,*.tsx,*.vue,.gitignore,.gitattributes,.editorconfig -Exclude *.bat,*.cmd; ^
$count = 0; ^
foreach ($file in $files) { ^
    $content = Get-Content -Path $file.FullName -Raw; ^
    if ($content -match '`r`n') { ^
        $content = $content -replace '`r`n', '`n'; ^
        [System.IO.File]::WriteAllText($file.FullName, $content, [System.Text.Encoding]::UTF8); ^
        Write-Host '已转换: ' $file.Name; ^
        $count++; ^
    } ^
}; ^
Write-Host ''; ^
Write-Host '========================================'; ^
Write-Host \"总共转换了 $count 个文件\"; ^
Write-Host '所有文件现已使用 Unix/Linux/macOS LF 换行符'; ^
Write-Host '========================================'; ^
"

echo.
echo 完成!
pause
