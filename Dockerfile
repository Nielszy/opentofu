FROM ghcr.io/opentofu/opentofu:1.11-minimal AS tofu

FROM debian:13-slim

COPY --from=tofu /usr/local/bin/tofu /usr/local/bin/tofu

RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace