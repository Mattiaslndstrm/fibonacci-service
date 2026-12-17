FROM golang:1.27.5@sha256:69a66737734b5ce5a8fd0d5f4a6f2cfa052d4c5771d9617947b0603680551deb AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -o /fibonacci-service .

FROM scratch
COPY --from=build /fibonacci-service /fibonacci-service
USER 65534:65534
EXPOSE 8080
ENTRYPOINT ["/fibonacci-service"]
