FROM golang:1.22-alpine AS build
WORKDIR /app

COPY go.mod ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o server

FROM scratch
ENV PORT=8080
EXPOSE 8080
COPY --from=build /app/server /server
ENTRYPOINT ["/server"]
