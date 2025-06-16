From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] naja: 0-unstable-2025-01-13 -> 0.1.16; libdwarf-lite: drop
Date: Mon, 16 Jun 2025 12:26:00 +0000
Message-ID: <417226.c2976461164@nixpkgs.nixlore.dev>
In-Reply-To: <417226@nixpkgs.nixlore.dev>
References: <417226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417226#issuecomment-2976461164
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417226`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/15680490938

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- naja
- naja.dev
- naja.lib

---

Error logs: `x86_64-darwin`

naja
<pre>[ 28%] Building CXX object src/snl/formats/verilog/CMakeFiles/naja_snl_verilog.dir/frontend/SNLVRLConstructor.cpp.o
[ 29%] Linking CXX executable yosys_liberty_tests
[ 29%] Built target yosys_liberty_tests
[ 29%] Building CXX object src/snl/formats/verilog/CMakeFiles/naja_snl_verilog.dir/frontend/SNLVRLConstructorUtils.cpp.o
[ 29%] Linking CXX shared library libsnl_netlists.dylib
[ 29%] Built target snl_netlists
[ 30%] Compiling Cap'n Proto schema snl_interface.capnp
*** Uncaught exception ***
kj/filesystem-disk-unix.c++:797: failed: openat(fd, path, O_DIRECTORY): Operation not permitted; path = usr/local/include
stack: 10fe55461 10fe55266 10fe55ab1 10fab5060 10fab69ff 10fab6941 10fe2abbd
make[2]: *** [src/snl/snl/serialization/capnp/CMakeFiles/naja_snl_dump.dir/build.make:81: src/snl/snl/serialization/capnp/snl_interface.capnp.c++] Error 1
make[1]: *** [CMakeFiles/Makefile2:3412: src/snl/snl/serialization/capnp/CMakeFiles/naja_snl_dump.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 30%] Building CXX object src/snl/formats/liberty/CMakeFiles/naja_snl_liberty.dir/SNLBooleanTree.cpp.o
[ 31%] Building CXX object src/snl/formats/verilog/CMakeFiles/naja_snl_verilog.dir/backend/SNLVRLDumper.cpp.o
[ 32%] Linking CXX static library libnaja_snl_liberty.a
[ 32%] Built target naja_snl_liberty
[ 32%] Linking CXX static library libnaja_snl_verilog.a
[ 32%] Built target naja_snl_verilog
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib
