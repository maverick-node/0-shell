# Build stage
FROM rust:1.81 as builder

WORKDIR /app

# Copy manifest files
COPY Cargo.toml Cargo.lock* ./

# Copy source code
COPY src ./src

# Build the application
RUN cargo build --release

# Runtime stage
FROM debian:bookworm-slim

WORKDIR /app

# Install basic utilities (optional but useful)
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy the compiled binary from builder
COPY --from=builder /app/target/release/0-shell /usr/local/bin/0-shell

# Set the shell as the entrypoint
ENTRYPOINT ["0-shell"]
