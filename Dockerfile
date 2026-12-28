FROM golang:1.21.13-alpine AS builder

WORKDIR /app

COPY . .

RUN go mod tidy

FROM golang:1.21.13-alpine AS runner

WORKDIR /app

COPY --from=builder /app /app
COPY --from=builder /go/pkg/mod /go/pkg/mod

EXPOSE 8001

CMD ["go", "run", "."]