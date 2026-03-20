# 使用官方轻量级 Alpine 镜像
FROM nginx:alpine

# 维护者信息
LABEL maintainer="creed@cyfee.com"

# 1. 替换默认的 Nginx 配置文件 (可选)
# 建议在本地准备好 nginx.conf
# COPY ./nginx.conf /etc/nginx/nginx.conf
# COPY ./default.conf /etc/nginx/conf.d/default.conf

# 2. 将静态资源复制到容器内的 web 目录
# COPY ./dist /usr/share/nginx/html

# 3. 设置时区为亚洲/上海 (Alpine 需要手动安装 tzdata)
RUN apk add --no-cache tzdata && \
    cp /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && \
    echo "Asia/Shanghai" > /etc/timezone && \
    apk del tzdata

# 4. 暴露 80 端口
EXPOSE 80

# 5. 启动 Nginx (容器启动时自动执行)
# nginx -g 'daemon off;' 是为了让 nginx 在前台运行，否则容器会自动退出
