From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Wed, 25 Jun 2025 14:44:54 +0000
Message-ID: <419026.c3005063907@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3005063907
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419026`

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/15879156940

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 7 packages built:

- jetbrains.clion
- jetbrains.goland
- jetbrains.idea-community-bin
- jetbrains.idea-ultimate
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.webstorm

---
### `aarch64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- jetbrains.clion
- jetbrains.rider

  :white_check_mark: 5 packages built:

- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.ruby-mine
- jetbrains.webstorm

---

Error logs: `aarch64-linux`

jetbrains.clion
<pre>searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_codecs_iso2022.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/unicodedata.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_codecs_cn.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_datetime.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_codecs_hk.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/array.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_lsprof.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_multibytecodec.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_testimportmultiple.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/binascii.cpython-38-aarch64-linux-gnu.so
    libz.so.1 -> found: /nix/store/4naij40hybv9hdsfvvf2b8h437w67bb1-zlib-1.3.1/lib
setting RPATH to: /nix/store/4naij40hybv9hdsfvvf2b8h437w67bb1-zlib-1.3.1/lib
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_pickle.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_elementtree.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/resource.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/gdb/linux/aarch64/lib/python3.8/lib-dynload/_queue.cpython-38-aarch64-linux-gnu.so
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/hih0zz503dmf94sv01gvm1l08jnfb85p-clion-2025.1.3/clion/bin/lldb/linux/aarch64/lib/liblldb.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

jetbrains.rider
<pre>searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_datetime.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_codecs_hk.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/array.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_lsprof.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_multibytecodec.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_testimportmultiple.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/binascii.cpython-38-aarch64-linux-gnu.so
    libz.so.1 -> found: /nix/store/4naij40hybv9hdsfvvf2b8h437w67bb1-zlib-1.3.1/lib
setting RPATH to: /nix/store/4naij40hybv9hdsfvvf2b8h437w67bb1-zlib-1.3.1/lib
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_pickle.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_elementtree.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/resource.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/lib-dynload/_queue.cpython-38-aarch64-linux-gnu.so
searching for dependencies of /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/python3.8/site-packages/lldb/_lldb.so
    liblldb.so -> found: /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib
setting RPATH to: /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/i6bbkj0zr88nm3hn84why300k6hjvrx4-rider-2025.1.3/rider/plugins/cidr-debugger-plugin/bin/lldb/linux/aarch64/lib/liblldb.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- jetbrains.clion
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.webstorm

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- jetbrains.rider
- jetbrains.ruby-mine

  :white_check_mark: 5 packages built:

- jetbrains.clion
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-ultimate
- jetbrains.webstorm

---

Error logs: `aarch64-darwin`

jetbrains.rider
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/brr8y5j32k2whyb82brk99x8v2y9xz8c-JetBrains.Rider-2025.1.3-aarch64.dmg
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1750862241 of file "./Rider.app/Contents/plugins/cidr-debugger-plugin/bin/lldb/mac/x64/LLDB.framework/Headers/SBWatchpointOptions.h"
warning: file "./Rider.app/Contents/plugins/cidr-debugger-plugin/bin/lldb/mac/x64/LLDB.framework/Headers/SBWatchpointOptions.h" may be generated; SOURCE_DATE_EPOCH may be non-deterministic
unpackPhase completed in 1 minutes 23 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
cp: error writing '/nix/store/iyappsxq6a8j31c0z65rcljcc4f041s6-rider-2025.1.3/Applications/Rider.app/Contents/plugins/fullLine/full-line-model-ws.zip': No space left on device</pre>

jetbrains.ruby-mine
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/n1kphxls6alx1463321c4jxiv2x12lpr-RubyMine-2025.1.3-aarch64.dmg
source root is .
unpackPhase completed in 43 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
cp: error writing '/nix/store/7dd9j1hmnjqams3f8fhgzd72964rqx00-ruby-mine-2025.1.3/Applications/RubyMine.app/Contents/plugins/ruby/rubysigs/rubysigs32/stdlib/tempfile/0/tempfile.rbs': No space left on device
cp: cannot create directory '/nix/store/7dd9j1hmnjqams3f8fhgzd72964rqx00-ruby-mine-2025.1.3/Applications/RubyMine.app/Contents/plugins/ruby/rubysigs/rubysigs32/stdlib/time/0': No space left on device</pre>
