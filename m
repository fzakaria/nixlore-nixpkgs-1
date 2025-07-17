From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Thu, 17 Jul 2025 07:50:10 +0000
Message-ID: <425529.c3083000481@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3083000481
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425529`

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/16337006461

---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- animeko
- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.jdk
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef-17
- jetbrains.jdk-no-jcef-17.debug
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- jetbrains.clion
- jetbrains.idea-community-src
- jetbrains.jdk-no-jcef-17
- jetbrains.jdk-no-jcef-17.debug
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.rider
- jetbrains.rust-rover

  :white_check_mark: 18 packages built:

- jetbrains.aqua
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.jdk
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.ruby-mine
- jetbrains.webstorm
- jetbrains.writerside

---

Error logs: `aarch64-linux`

jetbrains.clion
<pre>skipping /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
searching for dependencies of /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/plugins/clion-cwm-plugin/quiche-native/linux-aarch64/libquiche.so
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_aarch64.so
    libstdc++.so.6 -> found: /nix/store/kx9nkhikj7ylvjv0jq1c71i2q1jlwbkr-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/kx9nkhikj7ylvjv0jq1c71i2q1jlwbkr-gcc-14.3.0-lib/lib:/nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
skipping /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_amd64.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_x86.so because its architecture (x86) differs from target (AArch64)
skipping /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/plugins/python-ce/helpers/coveragepy_old/coverage/tracer.cpython-310-x86_64-linux-gnu.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/lib/native/linux-aarch64/libsqliteij.so
searching for dependencies of /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/lib/pty4j/linux/aarch64/libpty.so
skipping /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/lib/async-profiler/amd64/libasyncProfiler.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/lib/async-profiler/aarch64/libasyncProfiler.so
searching for dependencies of /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/lib/jna/aarch64/libjnidispatch.so
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/szwcj7xlmw3a3wpbgzjjcwyr06y1q7qr-clion-2025.1.2/clion/bin/lldb/linux/aarch64/lib/liblldb.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.jdk-no-jcef-17
<pre>  316 | #define starti Instruction_aarch64 do_not_use(this); set_current(&do_not_use)
      |                                    ^~~~~~~~~~
/build/source/src/hotspot/cpu/aarch64/assembler_aarch64.hpp:857:5: note: in expansion of macro 'starti'
/nix/store/4558qq2s191rahs99ksr4crcsbpwr51j-gnugrep-3.12/bin/grep: write error: Broken pipe
   ... (rest of output omitted)

* All command lines available in /build/source/build/linux-aarch64-server-release/make-support/failure-logs.
=== End of repeated output ===

No indication of failed target found.
Hint: Try searching the build log for '] Error'.
Hint: See doc/building.html#troubleshooting for assistance.

make[1]: *** [/build/source/make/Init.gmk:318: main] Error 2
make: *** [/build/source/make/Init.gmk:189: images] Error 2
+ do_exit 2
+ exit_code=2
+ '[' 0 -eq 1 ']'
+ '[' 0 -eq 1 ']'
+ exit 2</pre>

jetbrains.rider
<pre>searching for dependencies of /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/dotCommon/DotFiles/linux-arm64/libJetBrains.Dpa.CollectorApi.so
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
skipping /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64 because it is statically linked
skipping /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
skipping /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-x64/JetBrains.Profilers because its architecture (x64) differs from target (AArch64)
setting interpreter of /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-arm64/JetBrains.Profilers
searching for dependencies of /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-arm64/JetBrains.Profilers
    libstdc++.so.6 -> found: /nix/store/kx9nkhikj7ylvjv0jq1c71i2q1jlwbkr-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/kx9nkhikj7ylvjv0jq1c71i2q1jlwbkr-gcc-14.3.0-lib/lib:/nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-arm64/libSkiaSharp.so
    libfontconfig.so.1 -> found: /nix/store/yvf050d8iah3m8c4ygjxd7jjbclm34wb-fontconfig-2.16.2-lib/lib
setting RPATH to: /nix/store/yvf050d8iah3m8c4ygjxd7jjbclm34wb-fontconfig-2.16.2-lib/lib
searching for dependencies of /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-arm64/libHarfBuzzSharp.so
skipping /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/aspire-plugin/aspire-session-host/aspire-session-host because its architecture (x64) differs from target (AArch64)
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/73w243a0pgnkmip3ad4k5mpn2krb8qzh-rider-2025.1.2/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/liblldb.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.rust-rover
<pre>searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/ossaudiodev.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/xxlimited.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/unicodedata.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_struct.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/lib/native/linux-aarch64/libsqliteij.so
searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/lib/jna/aarch64/libjnidispatch.so
skipping /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/lib/async-profiler/amd64/libasyncProfiler.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/lib/async-profiler/aarch64/libasyncProfiler.so
searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/lib/pty4j/linux/aarch64/libpty.so
skipping /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/plugins/platform-ijent-impl/ijent-aarch64-unknown-linux-musl-release because it is statically linked
skipping /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/plugins/platform-ijent-impl/ijent-x86_64-unknown-linux-musl-release because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/plugins/cwm-plugin/quiche-native/linux-aarch64/libquiche.so
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
skipping /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64 because it is statically linked
skipping /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/w6gp8i4dpxqxq2nya9yk6l33nkqmwfgv-rust-rover-2025.1.3/rust-rover/bin/lldb/linux/aarch64/lib/liblldb.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>
