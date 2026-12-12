# Tải và chạy PC Optimizer.
# Cách dùng trên máy khách (PowerShell):  irm <URL của file này> | iex

$ErrorActionPreference = 'Stop'

# Link tải exe theo đúng phiên bản (không dùng "latest": mã kiểm tra bên dưới chỉ khớp với một bản)
$url  = 'https://github.com/chuongprovipno1-cloud/PcOptimizer/releases/download/v1.0/PcOptimizer.exe'
# SHA256 của PcOptimizer.exe bản 12/12/2026 18:19; đổi khi phát hành bản mới
$sha  = '25B69A9F39F06F794EE1C0060D914281F9795F76D1A67E208A52C57F811BCD76'
$dest = Join-Path $env:TEMP 'PcOptimizer.exe'

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12  # PowerShell 5.1 mặc định có thể dùng TLS cũ
Write-Host 'Đang tải PC Optimizer...'
Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing

# File bị sửa hoặc tải lỗi thì không chạy
if ((Get-FileHash $dest -Algorithm SHA256).Hash -ne $sha) {
    Remove-Item $dest -Force
    throw 'File tải về không khớp mã kiểm tra SHA256, đã xóa. Không chạy.'
}

Unblock-File $dest
Start-Process $dest -Verb RunAs
