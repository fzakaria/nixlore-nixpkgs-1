From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Fri, 15 Aug 2025 05:29:55 +0000
Message-ID: <413255.c3190657219@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3190657219
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413255`
Commit: `469fab0d260d82050b679f326fe75e1e0b7588be`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fex
- muvm

---

Error logs: `aarch64-linux`

fex
<pre>
[6649/6718] Linking CXX executable EmitterTests/Emitter_Loadstore_Tests
FAILED: EmitterTests/Emitter_Loadstore_Tests FEXCore/unittests/Emitter/Emitter_Loadstore_Tests-b12d07c_tests.cmake /build/source/build/FEXCore/unittests/Emitter/Emitter_Loadstore_Tests-b12d07c_tests.cmake
: &amp;&amp; /nix/store/wq44hhz0hv7700q0b8yjc8zr6cj3sdxq-clang-wrapper-19.1.7/bin/clang++ -O3 -DNDEBUG -fomit-frame-pointer -flto=thin -fuse-ld=lld -fPIE -pie -Xlinker --dependency-file=FEXCore/unittests/Emitter/CMakeFiles/Emitter_Loadstore_Tests.dir/link.d External/vixl/src/CMakeFiles/vixl.dir/code-buffer-vixl.cc.o External/vixl/src/CMakeFiles/vixl.dir/compiler-intrinsics-vixl.cc.o External/vixl/src/CMakeFiles/vixl.dir/cpu-features.cc.o External/vixl/src/CMakeFiles/vixl.dir/utils-vixl.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/assembler-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/assembler-sve-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/debugger-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/decoder-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/disasm-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/cpu-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/instructions-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/macro-assembler-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/macro-assembler-sve-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/operands-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/pointer-auth-aarch64.cc.o External/vixl/src/CMakeFiles/vixl.dir/aarch64/registers-aarch64.cc.o FEXCore/unittests/Emitter/CMakeFiles/Emitter_Loadstore_Tests.dir/Loadstore_Tests.cpp.o -o EmitterTests/Emitter_Loadstore_Tests  External/Catch2/src/libCatch2Main.a  FEXCore/Source/libFEXCore_Base.a  FEXCore/Source/libJemallocLibs.a  External/Catch2/src/libCatch2.a  /nix/store/07ymgn51nwfvsngh9zxnd2nhwj13ylzn-fmt-10.2.1/lib/libfmt.so.10.2.1  /nix/store/20mkvm8mcfyg1n8b5f059h7qgvg2zs1w-xxHash-0.8.3/lib/libxxhash.so  External/cephes/libcephes_128bit.a  External/SoftFloat-3e/libsoftfloat_3e.a  -ldl  External/jemalloc/libFEX_jemalloc.a  External/jemalloc_glibc/libFEX_jemalloc_glibc.a  -lpthread &amp;&amp; cd /build/source/build/FEXCore/unittests/Emitter &amp;&amp; /nix/store/2pbjx4gij8dvgs4cmh01dny1727jy5mi-cmake-3.31.7/bin/cmake -D TEST_TARGET=Emitter_Loadstore_Tests -D TEST_EXECUTABLE=/build/source/build/EmitterTests/Emitter_Loadstore_Tests -D TEST_EXECUTOR= -D TEST_WORKING_DIR=/build/source/build/FEXCore/unittests/Emitter -D TEST_SPEC= -D TEST_EXTRA_ARGS= -D TEST_PROPERTIES= -D TEST_PREFIX= -D TEST_SUFFIX=.Loadstore_Tests.Emitter -D TEST_LIST=Emitter_Loadstore_Tests_TESTS -D TEST_REPORTER= -D TEST_OUTPUT_DIR= -D TEST_OUTPUT_PREFIX= -D TEST_OUTPUT_SUFFIX= -D TEST_DL_PATHS= -D CTEST_FILE=/build/source/build/FEXCore/unittests/Emitter/Emitter_Loadstore_Tests-b12d07c_tests.cmake -P /build/source/External/Catch2/extras/CatchAddTests.cmake
&lt;jemalloc&gt;: Unsupported system page size
&lt;jemalloc&gt;: Unsupported system page size
&lt;jemalloc&gt;: Unsupported system page size
terminate called without an active exception
CMake Error at /build/source/External/Catch2/extras/CatchAddTests.cmake:70 (message):
  Error running test executable
  &#x27;/build/source/build/EmitterTests/Emitter_Loadstore_Tests&#x27;:

    Result: Subprocess aborted
    Output:

Call Stack (most recent call first):
  /build/source/External/Catch2/extras/CatchAddTests.cmake:175 (catch_discover_tests_impl)

ninja: build stopped: subcommand failed.</pre>
