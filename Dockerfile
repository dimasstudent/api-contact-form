FROM golang:1.22-alpine AS builder

ENV GO111MODULE=on \
    CGO_ENABLED=0 \
    GOOS=linux \
    GOARCH=amd64

# set working directory 
WORKDIR /app

# copy the source code 
COPY . . 

# downlaod dependencies
RUN go mod download 

# build the application 
RUN go build -o api-contact-form 


# stage 2 images to production 
FROM alpine:latest

# Install tzdata for timezone support
RUN apk add --no-cache tzdata

# Set the timezone environment variable (can be overridden by .env)
ENV TZ=Asia/Jakarta

# Configure the timezone
RUN ln -sf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# Set working directory
WORKDIR /app

# Create user and group for application
#
# Create a group with GID 1001
RUN addgroup -g 1001 binarygroup
# Create a user with UID 1001 and assign them to the 'binarygroup' group
RUN adduser -D -u 1001 -G binarygroup userapp

# Copy the binary from the builder stage
COPY --from=builder --chown=userapp:binarygroup /app/api-contact-form .

# Switch to the userapp user
USER userapp

# Expose port 8080
EXPOSE 8080

# Command to run the application
CMD ["./api-contact-form"]
