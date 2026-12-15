FROM --platform=$BUILDPLATFORM golang:alpine AS builder
ARG TARGETOS TARGETARCH
ARG DERPER_VERSION=latest
ENV GOTOOLCHAIN=auto
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH \
    go install -ldflags "-X tailscale.com/version.shortStamp=${DERPER_VERSION#v} -X tailscale.com/version.longStamp=${DERPER_VERSION#v}" \
      tailscale.com/cmd/derper@${DERPER_VERSION} && \
    cp "$(find /go/bin -type f -name derper)" /derper

FROM alpine:latest
RUN apk add --no-cache ca-certificates tzdata
COPY --from=builder /derper /usr/local/bin/derper
ENV TZ=Asia/Shanghai DERP_PORT=36666 STUN_PORT=3478 VERIFY_CLIENTS=true
VOLUME /var/lib/derper
CMD ["sh", "-c", "exec derper -hostname=${DERP_IP:?请设置 DERP_IP} -a=:${DERP_PORT} -http-port=-1 -stun-port=${STUN_PORT} -certmode=manual -certdir=/var/lib/derper/certs -c=/var/lib/derper/derper.key -verify-clients=${VERIFY_CLIENTS}"]
