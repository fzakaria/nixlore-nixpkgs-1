From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Wed, 16 Jul 2025 19:57:48 +0000
Message-ID: <425529.c3080126722@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3080126722
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#425529](https://github.com/NixOS/nixpkgs/pull/425529)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425529`

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/16327438719

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- animeko
- jetbrains.idea-community (jetbrains.idea-community-src)
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)

  :white_check_mark: 21 packages built:

- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.jdk
- jetbrains.jdk-no-jcef
- jetbrains.jdk-no-jcef.debug
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside

---

Error logs: `x86_64-linux`

animeko
<pre>setting RPATH to: /nix/store/6vzcxjxa2wlh3p9f5nhbk62bl3q313ri-gcc-14.3.0-lib/lib:/nix/store/fxwmabprl1nyxskbrygqlaps5kwg3fjv-gcc-14.3.0-libgcc/lib
auto-patchelf: 16 dependencies could not be satisfied
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access/libaccess_srt_plugin.so
warn: auto-patchelf ignoring missing libdc1394.so.25 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access/libdc1394_plugin.so
warn: auto-patchelf ignoring missing libsrt-gnutls.so.1.5 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/access_output/libaccess_output_srt_plugin.so
warn: auto-patchelf ignoring missing libspatialaudio.so.0 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/audio_filter/libspatialaudio_plugin.so
warn: auto-patchelf ignoring missing liba52-0.7.4.so wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/liba52_plugin.so
warn: auto-patchelf ignoring missing libdca.so.0 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libdca_plugin.so
warn: auto-patchelf ignoring missing libFLAC.so.12 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libflac_plugin.so
warn: auto-patchelf ignoring missing libtheoraenc.so.1 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libtheoradec.so.1 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libtheora_plugin.so
warn: auto-patchelf ignoring missing libx265.so.199 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/codec/libx265_plugin.so
warn: auto-patchelf ignoring missing libmpcdec.so.6 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libmpc_plugin.so
warn: auto-patchelf ignoring missing libsidplay2.so.1 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing libresid-builder.so.0 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/demux/libsid_plugin.so
warn: auto-patchelf ignoring missing liblua5.2.so.0 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/lua/liblua_plugin.so
warn: auto-patchelf ignoring missing libxml2.so.2 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/app/resources/lib/vlc/plugins/misc/libxml_plugin.so
error: auto-patchelf could not satisfy dependency libXxf86vm.so.1 wanted by /nix/store/y1y2l8an6hs504j3yd8gc26cszcyd8cc-animeko-4.11.1/lib/runtime/lib/libnativewindow_x11.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- jetbrains.clion
- jetbrains.idea-community-src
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
<pre>skipping /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
searching for dependencies of /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/plugins/clion-cwm-plugin/quiche-native/linux-aarch64/libquiche.so
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_aarch64.so
    libstdc++.so.6 -> found: /nix/store/kx9nkhikj7ylvjv0jq1c71i2q1jlwbkr-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/kx9nkhikj7ylvjv0jq1c71i2q1jlwbkr-gcc-14.3.0-lib/lib:/nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
skipping /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_amd64.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/plugins/python-ce/helpers/pydev/pydevd_attach_to_process/attach_linux_x86.so because its architecture (x86) differs from target (AArch64)
skipping /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/plugins/python-ce/helpers/coveragepy_old/coverage/tracer.cpython-310-x86_64-linux-gnu.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/lib/native/linux-aarch64/libsqliteij.so
searching for dependencies of /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/lib/pty4j/linux/aarch64/libpty.so
skipping /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/lib/async-profiler/amd64/libasyncProfiler.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/lib/async-profiler/aarch64/libasyncProfiler.so
searching for dependencies of /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/lib/jna/aarch64/libjnidispatch.so
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/zdrcgjp4q7qbmg9agn6zf72r43xklyhm-clion-2025.1.2/clion/bin/lldb/linux/aarch64/lib/liblldb.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.rider
<pre>searching for dependencies of /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/dotCommon/DotFiles/linux-arm64/libJetBrains.Dpa.CollectorApi.so
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
skipping /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64 because it is statically linked
skipping /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
skipping /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-x64/JetBrains.Profilers because its architecture (x64) differs from target (AArch64)
setting interpreter of /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-arm64/JetBrains.Profilers
searching for dependencies of /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-arm64/JetBrains.Profilers
    libstdc++.so.6 -> found: /nix/store/kx9nkhikj7ylvjv0jq1c71i2q1jlwbkr-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/kx9nkhikj7ylvjv0jq1c71i2q1jlwbkr-gcc-14.3.0-lib/lib:/nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-arm64/libSkiaSharp.so
    libfontconfig.so.1 -> found: /nix/store/yvf050d8iah3m8c4ygjxd7jjbclm34wb-fontconfig-2.16.2-lib/lib
setting RPATH to: /nix/store/yvf050d8iah3m8c4ygjxd7jjbclm34wb-fontconfig-2.16.2-lib/lib
searching for dependencies of /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/dotTrace.dotMemory/DotFiles/linux-arm64/libHarfBuzzSharp.so
skipping /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/aspire-plugin/aspire-session-host/aspire-session-host because its architecture (x64) differs from target (AArch64)
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/98c3c49qq235d5jlvny842hngrpa5mjp-rider-2025.1.2/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/liblldb.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.rust-rover
<pre>searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/ossaudiodev.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/xxlimited.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/unicodedata.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_struct.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/lib/native/linux-aarch64/libsqliteij.so
searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/lib/jna/aarch64/libjnidispatch.so
skipping /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/lib/async-profiler/amd64/libasyncProfiler.so because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/lib/async-profiler/aarch64/libasyncProfiler.so
searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/lib/pty4j/linux/aarch64/libpty.so
skipping /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/plugins/platform-ijent-impl/ijent-aarch64-unknown-linux-musl-release because it is statically linked
skipping /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/plugins/platform-ijent-impl/ijent-x86_64-unknown-linux-musl-release because its architecture (x64) differs from target (AArch64)
searching for dependencies of /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/plugins/cwm-plugin/quiche-native/linux-aarch64/libquiche.so
    libgcc_s.so.1 -> found: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/fvbzii8fprdizzjrxwh2nhs4jl1b9rfb-gcc-14.3.0-libgcc/lib
skipping /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64 because it is statically linked
skipping /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/0jb7i88csn999x4d25xfrw4aw8vskjbp-rust-rover-2025.1.3/rust-rover/bin/lldb/linux/aarch64/lib/liblldb.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>
