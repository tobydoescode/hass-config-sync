ARG BUILD_FROM
FROM ${BUILD_FROM}

# The Alpine release the base image is built on, which is also the base image's tag.
# Tracked as the base image so that the two move together.
# renovate: datasource=docker depName=ghcr.io/home-assistant/amd64-base
ARG ALPINE_VERSION=3.23

# Enable community repo for sops/age, then install deps
RUN apk add --no-cache --repository="https://dl-cdn.alpinelinux.org/alpine/v${ALPINE_VERSION}/community" \
    jq \
    curl \
    git \
    openssh-client \
    socat \
    sops \
    age

COPY src/run.sh src/reload_map.sh src/git.sh src/ha_api.sh src/webhook.sh /

RUN chmod +x /run.sh /reload_map.sh /git.sh /ha_api.sh /webhook.sh

CMD [ "/run.sh" ]
