# mbedtls Zig Wrapper

This wrapper builds upstream `mbedtls` as shared libraries via `zig build`.

Pinned upstream version: `v3.6.4`.

`v4.x` in git checkout requires generated sources and extra Python modules
(e.g. `jsonschema`) at build time. `v3.6.4` avoids this requirement and is
stable for cross-target wrapper builds.

## Build

Prerequisites:

- Zig `0.16.0+`
- `cmake` and `ninja`

Initialize vendor submodules:

```bash
git submodule update --init --recursive \
  native/wrapers/mbedtls/vendor/mbedtls
```

Build for current target:

```bash
zig build -Doptimize=ReleaseFast
```

Build for all supported targets:

```bash
zig build -Dall=true -Doptimize=ReleaseFast
```

Single-target output:

- `zig-out/lib/libmbedtls.so`
- `zig-out/lib/libmbedx509.so`
- `zig-out/lib/libmbedcrypto.so`
- `zig-out/include/mbedtls/*`
- `zig-out/include/psa/*`

`-Dall=true` output:

- `zig-out/lib/libmbedtls-<target>.so`
- `zig-out/lib/libmbedx509-<target>.so`
- `zig-out/lib/libmbedcrypto-<target>.so`
- `current.json` maps `<target>` to hash of `libmbedtls-<target>.so`
- hashed artifacts are copied to `../../artifacts/libs`

## How to use as dependency

For CMake consumers (`libdatachannel`, `re/baresip`) pass this install prefix:

- `MbedTLS_DIR=<wrapper>/.zig-cache/mbedtls/<target>/<build-type>/install/lib/cmake/MbedTLS`
- or `CMAKE_PREFIX_PATH=<wrapper>/.zig-cache/mbedtls/<target>/<build-type>/install`

and enable mbedtls mode in consumer build options.
