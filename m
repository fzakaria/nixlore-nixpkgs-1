From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.cppyy: init at 3.5.0
Date: Wed, 29 Jan 2025 13:53:41 +0000
Message-ID: <377524.c2621719557@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524#issuecomment-2621719557
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure:
```
> -- libc project is disabled
       > -- libclc project is disabled
       > -- lld project is disabled
       > -- lldb project is disabled
       > -- mlir project is disabled
       > -- openmp project is disabled
       > -- polly project is disabled
       > -- pstl project is disabled
       > -- flang project is disabled
       > -- Found libtool - /nix/store/6py65dicilvc6qxfra4mzw0xpxw2vc06-apple-sdk-11.3/Toolchains/XcodeDefault.xctoolchain/usr/bin/libtool
       > -- Found Python3: /nix/store/klq7f8aricx6ky3c8acys5v3rd3ryivh-python3-3.13.1/bin/python3.13 (found suitable version "3.13.1", minimum required is "3.0") found components: Interpreter
       > -- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR)
       > -- Could NOT find LibEdit (missing: LibEdit_INCLUDE_DIRS LibEdit_LIBRARIES)
       > -- Looking for backtrace
       > -- Looking for backtrace - not found
       > -- Could NOT find Backtrace (missing: Backtrace_LIBRARY)
       > CMake Error at interpreter/llvm-project/llvm/cmake/modules/CheckAtomic.cmake:59 (message):
       >   Host compiler appears to require libatomic, but cannot find it.
       > Call Stack (most recent call first):
       >   interpreter/llvm-project/llvm/cmake/config-ix.cmake:407 (include)
       >   interpreter/llvm-project/llvm/CMakeLists.txt:841 (include)
```
