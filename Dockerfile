FROM rust:1-bullseye AS builder
WORKDIR /code
COPY . .
RUN cargo build --release

FROM debian:bullseye-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
COPY --from=builder /code/target/release/xmtp-message-history-server /usr/local/bin/xmtp-message-history-server
RUN chmod +x /usr/local/bin/xmtp-message-history-server
ENV RUST_LOG=info
CMD ["/usr/local/bin/xmtp-message-history-server"]
