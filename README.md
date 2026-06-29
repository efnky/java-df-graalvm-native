# java-df-graalvm-native

Bölüm 3 — GraalVM native, tam statik (musl) binary, `scratch` runtime.

Build: `ghcr.io/graalvm/native-image-community:21-muslib` → `native-image --no-fallback --static --libc=musl`. Runtime: `FROM scratch` (OS/libc/JVM yok), `ENTRYPOINT ["/app"]`. Uygulama plain JDK `HttpServer`, `PORT` env (varsayılan 8080).

Beklenen (🔴 gözlem): ağır/uzun native build; Kaniko içinde GraalVM native-image derlemesi sorun çıkarabilir. Kök endpoint: `java-df-graalvm-native (GraalVM static-musl binary on scratch)`.
