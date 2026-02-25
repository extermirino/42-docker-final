FROM golang:1.22.0-alpine

WORKDIR /app

COPY go.mod go.sum .

RUN go mod download

COPY *.go *.db .

RUN go build -o app

CMD ["./app"]
