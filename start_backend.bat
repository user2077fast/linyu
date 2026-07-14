@echo off
set BASE=C:\Users\tim\Desktop\linyu
echo 1. Starting MySQL...
net start MySQL80
echo 2. Starting Redis...
start "Redis" /D "%BASE%\Redis-x64-5.0.14.1" redis-server.exe redis.windows.conf
echo 3. Starting MinIO...
start "MinIO" /D "%BASE%\minio" minio.exe server data --address ":9000"
echo 4. Starting RocketMQ...
set MQ=%BASE%\rocketmq-all-5.3.0-bin-release\rocketmq-all-5.3.0-bin-release\bin
start "RocketMQ-NS" /D "%MQ%" mqnamesrv.cmd
timeout /t 3 /nobreak >nul
start "RocketMQ-Broker" /D "%MQ%" mqbroker.cmd -n 127.0.0.1:9876
echo 5. Starting Backend...
start "Backend" /D "%BASE%\linyu-server" mvn spring-boot:run
echo.
echo Done! Backend: http://localhost:9200
pause
