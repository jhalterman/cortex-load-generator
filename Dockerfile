FROM golang:1.21 AS mod
WORKDIR $GOPATH/cortex-load-generator
COPY go.mod .
COPY go.sum .
RUN GO111MODULE=on go mod download

FROM golang:1.21 as build
WORKDIR $GOPATH/cortex-load-generator
COPY . .
RUN rm -fr ./vendor
RUN GO111MODULE=on CGO_ENABLED=0 GOOS=linux go build -o=/bin/cortex-load-generator ./cmd

FROM scratch
COPY --from=build /bin/cortex-load-generator /bin/cortex-load-generator
ENTRYPOINT ["/bin/cortex-load-generator"]
