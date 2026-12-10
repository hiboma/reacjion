FROM golang:1.27.4@sha256:6c84d962396dfb090cedb41e7ec9e9f979888641bb159a317a2bcb11c4f99bd5 AS builder

WORKDIR /go/src/github.com/hiboma/reacjion/
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -o reacjion .

FROM alpine:3.24.3@sha256:be2656061b536c1883c4034790e21d0a09c5aaaf51968b89368a3c0371ea2c9a
# The pinned Alpine image already includes ca-certificates-bundle.
RUN test -s /etc/ssl/certs/ca-certificates.crt \
 && adduser -D -H -u 10001 app
WORKDIR /app
COPY --from=builder /go/src/github.com/hiboma/reacjion/reacjion ./

USER 10001
CMD ["./reacjion"]
