From: "JBassett" <JBassett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Mon, 28 Jul 2025 13:15:32 +0000
Message-ID: <419026.c3127197900@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3127197900
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419026`
Commit: `962d1abbd9e38d430dd60105ae41e31679da5422`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- jetbrains.goland
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.phpstorm
- jetbrains.ruby-mine
- jetbrains.webstorm

  :white_check_mark: 6 packages built:

- jetbrains.clion
- jetbrains.dataspell
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.rust-rover

---

Error logs: `x86_64-linux`

jetbrains.goland
<pre>skipping /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/plugins/go-plugin/lib/dlv/linuxarm/dlv because its architecture (AArch64) differs from target (x64)
skipping /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/plugins/go-plugin/lib/dlv/linuxarmmusl/dlv because it is statically linked
skipping /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/plugins/go-plugin/lib/dlv/linuxmusl/dlv because it is statically linked
setting interpreter of /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/plugins/go-plugin/lib/dlv/linux/dlv
searching for dependencies of /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/plugins/go-plugin/lib/dlv/linux/dlv
searching for dependencies of /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
    libGL.so.1 -> not found!
    libX11.so.6 -> not found!
    libfontconfig.so.1 -> not found!
searching for dependencies of /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/jna/amd64/libjnidispatch.so
searching for dependencies of /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/pty4j/linux/x86-64/libpty.so
searching for dependencies of /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/async-profiler/amd64/libasyncProfiler.so
skipping /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/async-profiler/aarch64/libasyncProfiler.so because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/native/linux-x86_64/libsqliteij.so
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libGL.so.1 wanted by /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libX11.so.6 wanted by /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libfontconfig.so.1 wanted by /nix/store/pmd309n7cvzsbz369yqf8ql0qa0fg46h-goland-2025.1.4/goland/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.idea-community-bin
<pre>setting RPATH to: /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib
searching for dependencies of /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/plugins/platform-ijent-impl/ijent-x86_64-unknown-linux-musl-release
skipping /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/plugins/platform-ijent-impl/ijent-aarch64-unknown-linux-musl-release because it is statically linked
searching for dependencies of /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/plugins/cwm-plugin/quiche-native/linux-x86-64/libquiche.so
    libgcc_s.so.1 -> found: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/plugins/webp/lib/libwebp/linux/libwebp_jni.so
searching for dependencies of /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
    libGL.so.1 -> not found!
    libX11.so.6 -> not found!
    libfontconfig.so.1 -> not found!
searching for dependencies of /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/lib/jna/amd64/libjnidispatch.so
searching for dependencies of /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/lib/pty4j/linux/x86-64/libpty.so
searching for dependencies of /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/lib/native/linux-x86_64/libsqliteij.so
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libGL.so.1 wanted by /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libX11.so.6 wanted by /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libfontconfig.so.1 wanted by /nix/store/garw0bh1y0nilcbzrdddvd731gaqbr7p-idea-community-2025.1.4.1/idea-community/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.idea-ultimate
<pre>searching for dependencies of /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/plugins/Kotlin/bin/linux/LLDBFrontend
    liblldb.so -> found: /nix/store/vp3p515c53n678mww7phjnyfa2w5mc01-lldb-19.1.7/lib
    libstdc++.so.6 -> found: /nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib
    libgcc_s.so.1 -> found: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/vp3p515c53n678mww7phjnyfa2w5mc01-lldb-19.1.7/lib:/nix/store/fkw48vh7ivlvlmhp4j30hy2gvg00jgin-gcc-14.3.0-lib/lib:/nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
searching for dependencies of /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
    libGL.so.1 -> not found!
    libX11.so.6 -> not found!
    libfontconfig.so.1 -> not found!
searching for dependencies of /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/jna/amd64/libjnidispatch.so
searching for dependencies of /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/pty4j/linux/x86-64/libpty.so
searching for dependencies of /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/async-profiler/amd64/libasyncProfiler.so
skipping /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/async-profiler/aarch64/libasyncProfiler.so because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/native/linux-x86_64/libsqliteij.so
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libGL.so.1 wanted by /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libX11.so.6 wanted by /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libfontconfig.so.1 wanted by /nix/store/9kbyp3ln8pw41gxgfnami4hfi466z45w-idea-ultimate-2025.1.4.1/idea-ultimate/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.phpstorm
<pre>    libgcc_s.so.1 -> found: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
skipping /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
skipping /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64 because it is statically linked
searching for dependencies of /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/plugins/webp/lib/libwebp/linux/libwebp_jni.so
searching for dependencies of /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
    libGL.so.1 -> not found!
    libX11.so.6 -> not found!
    libfontconfig.so.1 -> not found!
searching for dependencies of /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/jna/amd64/libjnidispatch.so
searching for dependencies of /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/pty4j/linux/x86-64/libpty.so
searching for dependencies of /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/async-profiler/amd64/libasyncProfiler.so
skipping /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/async-profiler/aarch64/libasyncProfiler.so because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/native/linux-x86_64/libsqliteij.so
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libGL.so.1 wanted by /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libX11.so.6 wanted by /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libfontconfig.so.1 wanted by /nix/store/8jc27vyzl7g8dsv55rgvk1xzdnhsqn2k-phpstorm-2025.1.4.1/phpstorm/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.ruby-mine
<pre>searching for dependencies of /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/plugins/cwm-plugin/quiche-native/linux-x86-64/libquiche.so
    libgcc_s.so.1 -> found: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
skipping /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
skipping /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64 because it is statically linked
searching for dependencies of /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
    libGL.so.1 -> not found!
    libX11.so.6 -> not found!
    libfontconfig.so.1 -> not found!
searching for dependencies of /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/jna/amd64/libjnidispatch.so
searching for dependencies of /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/pty4j/linux/x86-64/libpty.so
searching for dependencies of /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/async-profiler/amd64/libasyncProfiler.so
skipping /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/async-profiler/aarch64/libasyncProfiler.so because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/native/linux-x86_64/libsqliteij.so
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libGL.so.1 wanted by /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libX11.so.6 wanted by /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libfontconfig.so.1 wanted by /nix/store/8qnkkzcdc83jncjkqdlfvbhld7i7n3vb-ruby-mine-2025.1.4.1/ruby-mine/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.webstorm
<pre>    libgcc_s.so.1 -> found: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
setting RPATH to: /nix/store/cg41x0ldk43qlsndsbladyl0k4dxanvh-gcc-14.3.0-libgcc/lib
skipping /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-amd64 because it is statically linked
skipping /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/plugins/gateway-plugin/lib/remote-dev-workers/remote-dev-worker-linux-arm64 because it is statically linked
searching for dependencies of /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/plugins/webp/lib/libwebp/linux/libwebp_jni.so
searching for dependencies of /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
    libGL.so.1 -> not found!
    libX11.so.6 -> not found!
    libfontconfig.so.1 -> not found!
searching for dependencies of /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/jna/amd64/libjnidispatch.so
searching for dependencies of /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/pty4j/linux/x86-64/libpty.so
searching for dependencies of /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/async-profiler/amd64/libasyncProfiler.so
skipping /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/async-profiler/aarch64/libasyncProfiler.so because its architecture (AArch64) differs from target (x64)
searching for dependencies of /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/native/linux-x86_64/libsqliteij.so
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libGL.so.1 wanted by /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libX11.so.6 wanted by /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
error: auto-patchelf could not satisfy dependency libfontconfig.so.1 wanted by /nix/store/dn6fwnfch7v4r4zi05qpwznvfkmks5k2-webstorm-2025.1.4.1/webstorm/lib/skiko-awt-runtime-all/libskiko-linux-x64.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>
