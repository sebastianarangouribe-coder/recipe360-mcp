@echo off
rem Starts Recipe360, the program installed on this computer, as Claude's MCP server (Windows).
rem The one-line installer from https://recipe.pulso360.ai puts it in %USERPROFILE%\.local\bin; otherwise it is looked up by name.
rem This script only starts the program: it reads nothing, sends nothing and changes nothing.
if exist "%USERPROFILE%\.local\bin\recipe360.exe" (
  "%USERPROFILE%\.local\bin\recipe360.exe" mcp
  exit /b %ERRORLEVEL%
)
where recipe360 >nul 2>nul
if %ERRORLEVEL% equ 0 (
  recipe360 mcp
  exit /b %ERRORLEVEL%
)
echo Recipe360 is not installed on this computer. Install it from https://recipe.pulso360.ai and restart Claude. 1>&2
exit /b 1
