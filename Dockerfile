# --- build stage: GraalVM native-image with musl for fully static linking ---
FROM ghcr.io/graalvm/native-image-community:21-muslib AS build
WORKDIR /build
COPY src ./src
RUN javac -d out src/main/java/com/example/Main.java \
 && native-image --no-fallback --static --libc=musl -cp out com.example.Main app

# --- runtime stage: scratch (no OS, no libc, no JVM) ---
FROM scratch
COPY --from=build /build/app /app
EXPOSE 8080
ENTRYPOINT ["/app"]
