From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-05-30 -> 0-unstable-2025-06-30
Date: Sun, 29 Jun 2025 14:11:25 +0000
Message-ID: <420986.c3016735196@nixpkgs.nixlore.dev>
In-Reply-To: <420986@nixpkgs.nixlore.dev>
References: <420986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420986#issuecomment-3016735196
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420986`

Logs: https://github.com/Emin017/nixpkgs-review-gha/actions/runs/15955756049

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
<pre>PGNetlist.cc:(.text+0x1df0): undefined reference to `create_pg_netlist'
/nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: PGNetlist.cc:(.text+0x1e0c): undefined reference to `create_pg_node'
/nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: PGNetlist.cc:(.text+0x1e34): undefined reference to `create_pg_edge'
/nix/store/5whsnz1hk7vfr5hf8fys1948gngdydhf-binutils-2.44/bin/ld: lib/libpg-netlist.a(PGNetlist.cc.o): in function `iir::IRPGNetlistBuilder::createRustRCData()':
PGNetlist.cc:(.text+0x1f68): undefined reference to `create_rc_data'
collect2: error: ld returned 1 exit status
[1201/1203] Building CXX object src/operation/iNO/test/CMakeFiles/test_run_no.dir/run_no.cpp.o
In file included from /nix/store/qzl7clzvis5z0b03gq9v67v1m4i8k68x-gcc-14.3.0/include/c++/14.3.0/aarch64-unknown-linux-gnu/bits/os_defines.h:39,
                 from /nix/store/qzl7clzvis5z0b03gq9v67v1m4i8k68x-gcc-14.3.0/include/c++/14.3.0/aarch64-unknown-linux-gnu/bits/c++config.h:683,
                 from /nix/store/qzl7clzvis5z0b03gq9v67v1m4i8k68x-gcc-14.3.0/include/c++/14.3.0/bits/version.h:49,
                 from /nix/store/qzl7clzvis5z0b03gq9v67v1m4i8k68x-gcc-14.3.0/include/c++/14.3.0/any:35,
                 from /build/iEDA-src-2025-06-29/src/operation/iNO/api/NoApi.hpp:19,
                 from /build/iEDA-src-2025-06-29/src/operation/iNO/test/run_no.cpp:17:
/nix/store/98lw57pks2w9lj0bxpsqykacz0hpn6hm-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
[1202/1203] Linking CXX shared module /nix/store/hv9lvpy9p6fm2y144fgaxlgyrch6mc60-iEDA-0-unstable-2025-06-29/bin/ista_cpp.cpython-313-aarch64-linux-gnu.so
lto-wrapper: warning: using serial compilation of 2 LTRANS jobs
lto-wrapper: note: see the '-flto' option documentation for more information
ninja: build stopped: subcommand failed.</pre>
