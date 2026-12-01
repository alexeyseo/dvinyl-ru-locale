# Russian locale on top of an official DVinyl image.
#
#   docker build -t dvinyl:ru .
#
# Then point your compose file at dvinyl:ru (see docker-compose.example.yml).
#
# UPSTREAM takes another release without editing this file:
#   docker build --build-arg UPSTREAM=ghcr.io/kyonew/dvinyl:3.3.1 -t dvinyl:ru .
#
# This locale targets DVinyl 4.0.1. Official images exist for 4.0.0 and later, so this file is the
# normal route; Dockerfile.source is kept for a release that ships no image yet.
ARG UPSTREAM=ghcr.io/kyonew/dvinyl:4.0.1
FROM ${UPSTREAM}

# The locale is a new file: upstream updates never touch it.
COPY locales/ru.json /app/locales/ru.json

# Seven registration points, eight edits. The script is idempotent and fails with a readable message when
# upstream has rewritten one of the lines it cuts into.
COPY apply-ru-locale.js /tmp/apply-ru-locale.js
RUN node /tmp/apply-ru-locale.js && rm /tmp/apply-ru-locale.js
