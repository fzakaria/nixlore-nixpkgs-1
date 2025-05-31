From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-04-14 -> 0-unstable-2025-05-30
Date: Sat, 31 May 2025 05:34:23 +0000
Message-ID: <412566.c2924367435@nixpkgs.nixlore.dev>
In-Reply-To: <412566@nixpkgs.nixlore.dev>
References: <412566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412566#issuecomment-2924367435
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 412566`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/15360337655

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- ieda

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- ieda

---

Error logs: `aarch64-linux`

ieda
<pre>PGNetlist.cc:(.text+0x1b30): undefined reference to `create_pg_netlist'
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: PGNetlist.cc:(.text+0x1b4c): undefined reference to `create_pg_node'
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: PGNetlist.cc:(.text+0x1b74): undefined reference to `create_pg_edge'
/nix/store/ammn9r8dxwx0rdssbl6y9mlgrx4g2808-binutils-2.44/bin/ld: lib/libpg-netlist.a(PGNetlist.cc.o): in function `iir::IRPGNetlistBuilder::createRustRCData()':
PGNetlist.cc:(.text+0x1ca8): undefined reference to `create_rc_data'
collect2: error: ld returned 1 exit status
[1174/1176] Linking CXX shared module /nix/store/a6azrrn7ih6vgksqj8p003nvxrdg2wy9-iEDA-0-unstable-2025-05-30/bin/ista_cpp.cpython-312-aarch64-linux-gnu.so
lto-wrapper: warning: using serial compilation of 2 LTRANS jobs
lto-wrapper: note: see the '-flto' option documentation for more information
[1175/1176] Building CXX object src/operation/iNO/test/CMakeFiles/test_run_no.dir/run_no.cpp.o
In file included from /nix/store/nnsfrpjjdfj1g8ydgv6g4lxhlxkqwalb-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/aarch64-unknown-linux-gnu/bits/os_defines.h:39,
                 from /nix/store/nnsfrpjjdfj1g8ydgv6g4lxhlxkqwalb-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/aarch64-unknown-linux-gnu/bits/c++config.h:683,
                 from /nix/store/nnsfrpjjdfj1g8ydgv6g4lxhlxkqwalb-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/bits/version.h:49,
                 from /nix/store/nnsfrpjjdfj1g8ydgv6g4lxhlxkqwalb-gcc-14.2.1.20250322/include/c++/14.2.1.20250322/any:35,
                 from /build/iEDA-src-2025-05-30/src/operation/iNO/api/NoApi.hpp:19,
                 from /build/iEDA-src-2025-05-30/src/operation/iNO/test/run_no.cpp:17:
/nix/store/csm3b8klpnl4748bpqi4wg3nsc81bly4-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
ninja: build stopped: subcommand failed.</pre>
