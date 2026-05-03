# 1. 基础镜像：选择 Go 官方 Alpine 轻量级镜像
FROM golang:1.21-alpine

# 安装必要的系统级依赖
RUN apk add --no-cache git gcc musl-dev

# 2. 工作目录：全局设定为 /app
WORKDIR /app

# 4. 拷贝模块声明文件并下载依赖，以便缓存
COPY go.mod go.sum ./
RUN go mod download

# 3. 代码拷贝：将当前目录下所有文件拷贝到容器 /app 目录下
COPY . .

# 7. 启动命令：运行示例脚本
CMD ["go", "run", "examples/login/bot_runner.go"]
