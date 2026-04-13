// mbedtls artifacts are built by upstream CMake from vendor/mbedtls.
// This Zig file exists to keep wrapper layout consistent across projects.
comptime {
    _ = @import("std");
}
