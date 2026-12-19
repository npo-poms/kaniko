FROM martizih/kaniko:v1.29.3-alpine@sha256:994684e2c56bf0e5b46d5291720929dbb7c796384346c9cee3ab20e0da7340b9


LABEL maintainer=poms@mmprogrami.nl
LABEL org.opencontainers.image.description='An extension of kaniko-project/executor that contains some script for deploying maven projects to CHP5 @ NPO'

ENV KANIKO_SCRIPTS=/ \
    TZ=Europe/Amsterdam
COPY scripts/*  $KANIKO_SCRIPTS

RUN apk update && apk add --no-cache util-linux-misc moreutils tzdata \
    && ln -snf /usr/share/zoneinfo/${TZ} /etc/localtime \
    && echo "${TZ}" > /etc/timezone

RUN  chmod +x ${KANIKO_SCRIPTS}script.sh

# This is default for docker, handy in gitlab when it is like that, so you don't need to specifiy it everytime
ENTRYPOINT ["/bin/sh", "-c"]
CMD ["sh"]