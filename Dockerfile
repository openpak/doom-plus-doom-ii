# syntax=docker/dockerfile:1
# DOOM + DOOM II backend stubs (Switch 01008CB01E52E000). Plain HTTP on 23630;
# TLS for the clients' https hosts is terminated in front.
FROM --platform=$BUILDPLATFORM golang:1.26-alpine@sha256:d8fb4fff81351d1107e8cf6e1e542e556dcb78bb55e70631c65813e4a4e685dd AS build
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH GOWORK=off go build -trimpath -buildvcs=false -ldflags="-s -w" -o /out/doom-plus-doom-iid ./cmd/doom-plus-doom-iid

FROM gcr.io/distroless/static@sha256:4c2cd1dee442c9a99924a378c7c126fac8fef14771579ef567c3f2bdd7a5122a
COPY --from=build /out/doom-plus-doom-iid /doom-plus-doom-iid
USER nonroot:nonroot
EXPOSE 23630 23631
ENTRYPOINT ["/doom-plus-doom-iid"]
