直接用 (https://github.com/tailscale/tailscale/pull/15208) 官方的IP自签证书功能，自动生成Tailscale Derp 镜像（纯IP无需域名）并上传到Docker Hub(https://hub.docker.com/r/petraklux/tailscale-derp) 

• 版本跟踪：每周一定时查询官方最新正式版。该版本已发布过就跳过，需要重建自动生成Tailscale Derp 镜像（纯IP无需域名） 时勾选 force。

• 版本标签：推送 latest 和官方版本号（如 v1.x.y），两者都包含 amd64 和 arm64。

• 发布前检查：两种架构都要通过模块版本、CPU 架构、derper -version 和 HTTPS 启动测试，任何一项失败都不会推送。

• 构建记录：自动写到仓库的 Releases 页面，包括镜像摘要、构建时间、运行日志链接、官方更新说明和版本对比链接。
