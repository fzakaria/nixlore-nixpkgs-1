From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Sat, 09 Mar 2024 05:42:37 +0000
Message-ID: <292043.c1986740316@nixpkgs.nixlore.dev>
In-Reply-To: <292043@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#issuecomment-1986740316
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `aarch64-darwin` build failed on `/nix/store/dfw5k8iw306ck9snh2ryy360033inzpp-llvm-16.0.6.drv`

```
[3434/4188] Linking CXX shared module lib/LLVMPolly.so
FAILED: lib/LLVMPolly.so
: && /nix/store/z2j06r26xwdqvf81xw2l2la9dmknignl-bootstrap-stage-xclang-clang-wrapper-boot/bin/clang++ -stdlib=libc++ -fPIC -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availability-new -W>
ld: file not found: @rpath/lib/libc++abi.dylib for architecture arm64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
[3435/4188] Linking C executable bin/polly-isl-test
[3436/4188] Building CXX object tools/polly/unittests/Support/CMakeFiles/ISLToolsTests.dir/ISLTools.cpp.o
[3437/4188] Building CXX object tools/polly/unittests/DeLICM/CMakeFiles/DeLICMTests.dir/DeLICMTest.cpp.o
[3438/4188] Building CXX object tools/polly/unittests/Isl/CMakeFiles/IslTests.dir/IslTest.cpp.o
[3439/4188] Building CXX object tools/polly/unittests/ScopPassManager/CMakeFiles/ScopPassManagerTests.dir/PassManagerTest.cpp.o
[3440/4188] Linking CXX shared library lib/libLLVM.dylib
[3441/4188] Building CXX object tools/sancov/CMakeFiles/sancov.dir/sancov.cpp.o
ninja: build stopped: subcommand failed.
```
