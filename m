From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Sun, 05 Jan 2025 22:40:07 +0000
Message-ID: <365033.c2571774663@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#issuecomment-2571774663
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365033`

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- whisper-cpp
- whisper-cpp-vulkan

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- whisper-cpp
- whisper-cpp-vulkan

---

## Log:
```txt
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rwjn197xn0iv5hixl7lsq0yci71amkjp-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/snd07fjxx6qmm1n9gkwhr1jwshxrr97a-download-models.patch
patching file models/download-ggml-model.sh
Hunk #2 succeeded at 54 (offset 2 lines).
Hunk #3 succeeded at 84 (offset 2 lines).
Hunk #4 succeeded at 106 (offset 4 lines).
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/share/doc/whisper-cpp -DCMAKE_INSTALL_INFODIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/nn6blgh7kybrzxkpbg5ngdk379w4gpw6-cctools-binutils-darwin-wrapper-1010.6/bin/strip -DCMAKE_RANLIB=/nix/store/nn6blgh7kybrzxkpbg5ngdk379w4gpw6-cctools-binutils-darwin-wrapper-1010.6/bin/ranlib -DCMAKE_AR=/nix/store/nn6blgh7kybrzxkpbg5ngdk379w4gpw6-cctools-binutils-darwin-wrapper-1010.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2 -DCMAKE_SKIP_BUILD_RPATH:BOOL=TRUE -DGGML_CUDA:BOOL=FALSE -DGGML_HIPBLAS:BOOL=FALSE -DGGML_VULKAN:BOOL=FALSE -DWHISPER_SDL2:BOOL=TRUE -DGGML_LTO:BOOL=TRUE -DGGML_NATIVE:BOOL=FALSE -DBUILD_SHARED_LIBS:BOOL=TRUE -DGGML_BACKEND_DL:BOOL=TRUE -DGGML_CPU_ALL_VARIANTS:BOOL=TRUE -DGGML_METAL:BOOL=FALSE -DGGML_METAL_EMBED_LIBRARY:BOOL=FALSE -DWHISPER_COREML:BOOL=TRUE -DWHISPER_COREML_ALLOW_FALLBACK:BOOL=TRUE
-- The C compiler identification is Clang 19.1.5
-- The CXX compiler identification is Clang 19.1.5
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/p7ck87mq20ngn4rv8w52imx4c80qj801-clang-wrapper-19.1.5/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/p7ck87mq20ngn4rv8w52imx4c80qj801-clang-wrapper-19.1.5/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
[33mCMake Warning at cmake/build-info.cmake:14 (message):
  Git not found.  Build info will not be accurate.
Call Stack (most recent call first):
  CMakeLists.txt:90 (include)

[0m
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Accelerate framework found
-- Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES) 
-- Could NOT find OpenMP_CXX (missing: OpenMP_CXX_FLAGS OpenMP_CXX_LIB_NAMES) 
-- Could NOT find OpenMP (missing: OpenMP_C_FOUND OpenMP_CXX_FOUND) 
[33mCMake Warning at ggml/src/CMakeLists.txt:174 (message):
  OpenMP not found

[0m
-- Looking for dgemm_
-- Looking for dgemm_ - found
-- Found BLAS: /nix/store/xaz8wm57948ymrxbjvdfk8mnqli3xvyp-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Accelerate.framework
-- BLAS found, Libraries: /nix/store/xaz8wm57948ymrxbjvdfk8mnqli3xvyp-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Accelerate.framework
-- BLAS found, Includes: 
[33mCMake Warning at ggml/src/CMakeLists.txt:1068 (message):
  IPO is not supported: Change Dir:
  '/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/bin'




  Run Build Command(s):
  /nix/store/w8ngrsfh2zimq4a16rgrrm23skcss5v4-ninja-1.12.1/bin/ninja -v

  [1/4]
  /nix/store/p7ck87mq20ngn4rv8w52imx4c80qj801-clang-wrapper-19.1.5/bin/clang++
  -flto=thin -isysroot
  /nix/store/xaz8wm57948ymrxbjvdfk8mnqli3xvyp-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
  -MD -MT CMakeFiles/foo.dir/foo.cpp.o -MF CMakeFiles/foo.dir/foo.cpp.o.d -o
  CMakeFiles/foo.dir/foo.cpp.o -c
  /tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/src/foo.cpp


  [2/4]
  /nix/store/p7ck87mq20ngn4rv8w52imx4c80qj801-clang-wrapper-19.1.5/bin/clang++
  -flto=thin -isysroot
  /nix/store/xaz8wm57948ymrxbjvdfk8mnqli3xvyp-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
  -MD -MT CMakeFiles/boo.dir/main.cpp.o -MF CMakeFiles/boo.dir/main.cpp.o.d
  -o CMakeFiles/boo.dir/main.cpp.o -c
  /tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/src/main.cpp


  [3/4] : &&
  /nix/store/6fxjmcjgfz338702p9ps26r0s1bakqbk-cmake-3.30.5/bin/cmake -E rm -f
  libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a
  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND"
  libfoo.a &&
  /nix/store/6fxjmcjgfz338702p9ps26r0s1bakqbk-cmake-3.30.5/bin/cmake -E touch
  libfoo.a && :

  FAILED: libfoo.a

  : && /nix/store/6fxjmcjgfz338702p9ps26r0s1bakqbk-cmake-3.30.5/bin/cmake -E
  rm -f libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a
  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND"
  libfoo.a &&
  /nix/store/6fxjmcjgfz338702p9ps26r0s1bakqbk-cmake-3.30.5/bin/cmake -E touch
  libfoo.a && :

  /bin/sh: CMAKE_CXX_COMPILER_AR-NOTFOUND: command not found

  ninja: build stopped: subcommand failed.




[0m
-- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
-- CMAKE_SYSTEM_PROCESSOR: x86_64
-- x86 detected
-- CoreML framework found
-- SDL2_INCLUDE_DIRS = /nix/store/559pp9a0iv0zc78ajjp8465w6nc99x94-SDL2-2.30.6-dev/include;/nix/store/559pp9a0iv0zc78ajjp8465w6nc99x94-SDL2-2.30.6-dev/include/SDL2;/nix/store/559pp9a0iv0zc78ajjp8465w6nc99x94-SDL2-2.30.6-dev/include/SDL2;/nix/store/559pp9a0iv0zc78ajjp8465w6nc99x94-SDL2-2.30.6-dev/include/SDL2
-- SDL2_LIBRARIES    = SDL2::SDL2
-- Configuring done (36.3s)
[33mCMake Warning (dev):
  Policy CMP0068 is not set: RPATH settings on macOS do not affect
  install_name.  Run "cmake --help-policy CMP0068" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

  For compatibility with older versions of CMake, the install_name fields for
  the following targets are still affected by RPATH settings:

   whisper
   whisper.coreml

This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    GGML_BACKEND_DL
    GGML_CPU_ALL_VARIANTS
    GGML_METAL_EMBED_LIBRARY

[0m
-- Build files have been written to: /tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 46 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8
[1/47] Building C object ggml/src/CMakeFiles/ggml.dir/ggml-alloc.c.o
[2/47] Building CXX object src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder.mm.o
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/src/coreml/whisper-encoder.mm:31:44: warning: 'whisper_encoder_impl' is only available on macOS 12.0 or newer [-Wunguarded-availability-new]
   31 |     const void * data = CFBridgingRetain([[whisper_encoder_impl alloc] initWithContentsOfURL:url_model configuration:config error:nil]);
      |                                            ^~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/src/coreml/whisper-encoder-impl.h:41:12: note: 'whisper_encoder_impl' has been marked as being introduced in macOS 12.0 here, but the deployment target is macOS 11.3.0
   41 | @interface whisper_encoder_impl : NSObject
      |            ^
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/src/coreml/whisper-encoder.mm:31:44: note: enclose 'whisper_encoder_impl' in an @available check to silence this warning
   31 |     const void * data = CFBridgingRetain([[whisper_encoder_impl alloc] initWithContentsOfURL:url_model configuration:config error:nil]);
      |                                            ^~~~~~~~~~~~~~~~~~~~
   32 | 
   33 |     if (data == NULL) {
   34 |         return NULL;
   35 |     }
   36 | 
   37 |     whisper_coreml_context * ctx = new whisper_coreml_context;
   38 | 
   39 |     ctx->data = data;
      |                      
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/src/coreml/whisper-encoder.mm:65:9: warning: 'whisper_encoder_implOutput' is only available on macOS 12.0 or newer [-Wunguarded-availability-new]
   65 |         whisper_encoder_implOutput * outCoreML = [(__bridge id) ctx->data predictionFromLogmel_data:inMultiArray error:nil];
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/src/coreml/whisper-encoder-impl.h:29:12: note: 'whisper_encoder_implOutput' has been marked as being introduced in macOS 12.0 here, but the deployment target is macOS 11.3.0
   29 | @interface whisper_encoder_implOutput : NSObject<MLFeatureProvider>
      |            ^
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/src/coreml/whisper-encoder.mm:65:9: note: enclose 'whisper_encoder_implOutput' in an @available check to silence this warning
   65 |         whisper_encoder_implOutput * outCoreML = [(__bridge id) ctx->data predictionFromLogmel_data:inMultiArray error:nil];
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~                                                                                          
2 warnings generated.
[3/47] Building C object ggml/src/CMakeFiles/ggml.dir/ggml-aarch64.c.o
[4/47] Building C object src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder-impl.m.o
[5/47] Linking CXX shared library src/libwhisper.coreml.dylib
[6/47] Building CXX object ggml/src/CMakeFiles/ggml.dir/ggml-backend.cpp.o
[7/47] Building C object ggml/src/CMakeFiles/ggml.dir/ggml.c.o
[8/47] Building CXX object ggml/src/CMakeFiles/ggml.dir/ggml-blas.cpp.o
[9/47] Building CXX object examples/CMakeFiles/common.dir/grammar-parser.cpp.o
[10/47] Building CXX object examples/CMakeFiles/common-sdl.dir/common-sdl.cpp.o
[11/47] Linking CXX static library examples/libcommon-sdl.a
[12/47] Building CXX object examples/wchess/libwchess/CMakeFiles/wchess-core.dir/WChess.cpp.o
[13/47] Building C object ggml/src/CMakeFiles/ggml.dir/ggml-quants.c.o
[14/47] Building CXX object examples/CMakeFiles/common.dir/common-ggml.cpp.o
[15/47] Building CXX object examples/wchess/libwchess/CMakeFiles/wchess-core.dir/Chessboard.cpp.o
[16/47] Building CXX object examples/bench/CMakeFiles/bench.dir/bench.cpp.o
[17/47] Building CXX object examples/main/CMakeFiles/main.dir/main.cpp.o
[18/47] Building C object ggml/src/CMakeFiles/ggml.dir/ggml-cpu.c.o
[19/47] Building CXX object examples/stream/CMakeFiles/stream.dir/stream.cpp.o
[20/47] Linking CXX shared library ggml/src/libggml.dylib
[21/47] Building CXX object examples/CMakeFiles/common.dir/common.cpp.o
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/examples/common.cpp:266:31: warning: 'codecvt_utf8<wchar_t>' is deprecated [-Wdeprecated-declarations]
  266 |     std::wstring_convert<std::codecvt_utf8<wchar_t>> converter;
      |                               ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/codecvt:193:28: note: 'codecvt_utf8<wchar_t>' has been explicitly marked deprecated here
  193 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 codecvt_utf8 : public __codecvt_utf8<_Elem> {
      |                            ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:723:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  723 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:688:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  688 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/examples/common.cpp:266:10: warning: 'wstring_convert<std::codecvt_utf8<wchar_t>>' is deprecated [-Wdeprecated-declarations]
  266 |     std::wstring_convert<std::codecvt_utf8<wchar_t>> converter;
      |          ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/locale:3145:28: note: 'wstring_convert<std::codecvt_utf8<wchar_t>>' has been explicitly marked deprecated here
 3145 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wstring_convert {
      |                            ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:723:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  723 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:688:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  688 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/examples/common.cpp:272:31: warning: 'codecvt_utf8<wchar_t>' is deprecated [-Wdeprecated-declarations]
  272 |     std::wstring_convert<std::codecvt_utf8<wchar_t>> converter;
      |                               ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/codecvt:193:28: note: 'codecvt_utf8<wchar_t>' has been explicitly marked deprecated here
  193 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 codecvt_utf8 : public __codecvt_utf8<_Elem> {
      |                            ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:723:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  723 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:688:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  688 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/examples/common.cpp:272:10: warning: 'wstring_convert<std::codecvt_utf8<wchar_t>>' is deprecated [-Wdeprecated-declarations]
  272 |     std::wstring_convert<std::codecvt_utf8<wchar_t>> converter;
      |          ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/locale:3145:28: note: 'wstring_convert<std::codecvt_utf8<wchar_t>>' has been explicitly marked deprecated here
 3145 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wstring_convert {
      |                            ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:723:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  723 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:688:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  688 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
4 warnings generated.
[22/47] Building CXX object examples/command/CMakeFiles/command.dir/command.cpp.o
[23/47] Building CXX object examples/quantize/CMakeFiles/quantize.dir/quantize.cpp.o
[24/47] Building CXX object examples/talk-llama/CMakeFiles/talk-llama.dir/llama-vocab.cpp.o
[25/47] Building CXX object examples/talk-llama/CMakeFiles/talk-llama.dir/llama-grammar.cpp.o
[26/47] Building CXX object examples/talk-llama/CMakeFiles/talk-llama.dir/talk-llama.cpp.o
[27/47] Building CXX object src/CMakeFiles/whisper.dir/whisper.cpp.o
[28/47] Building CXX object examples/talk-llama/CMakeFiles/talk-llama.dir/llama-sampling.cpp.o
[29/47] Linking CXX shared library src/libwhisper.1.7.2.dylib
[30/47] Building CXX object examples/talk-llama/CMakeFiles/talk-llama.dir/unicode-data.cpp.o
[31/47] Creating library symlink src/libwhisper.1.dylib src/libwhisper.dylib
[32/47] Linking CXX static library examples/libcommon.a
[33/47] Linking CXX static library examples/wchess/libwchess/libwchess-core.a
[34/47] Linking CXX executable bin/bench
[35/47] Linking CXX executable bin/main
[36/47] Linking CXX executable bin/stream
[37/47] Linking CXX executable bin/command
[38/47] Linking CXX executable bin/quantize
[39/47] Building CXX object examples/wchess/wchess.cmd/CMakeFiles/wchess.dir/wchess.cmd.cpp.o
[40/47] Linking CXX executable bin/wchess
[41/47] Building CXX object examples/talk-llama/CMakeFiles/talk-llama.dir/unicode.cpp.o
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/examples/talk-llama/unicode.cpp:204:31: warning: 'codecvt_utf8<wchar_t>' is deprecated [-Wdeprecated-declarations]
  204 |     std::wstring_convert<std::codecvt_utf8<wchar_t>> conv;
      |                               ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/codecvt:193:28: note: 'codecvt_utf8<wchar_t>' has been explicitly marked deprecated here
  193 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 codecvt_utf8 : public __codecvt_utf8<_Elem> {
      |                            ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:723:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  723 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:688:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  688 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/examples/talk-llama/unicode.cpp:204:10: warning: 'wstring_convert<std::codecvt_utf8<wchar_t>>' is deprecated [-Wdeprecated-declarations]
  204 |     std::wstring_convert<std::codecvt_utf8<wchar_t>> conv;
      |          ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/locale:3145:28: note: 'wstring_convert<std::codecvt_utf8<wchar_t>>' has been explicitly marked deprecated here
 3145 | class _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wstring_convert {
      |                            ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:723:41: note: expanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'
  723 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED
      |                                         ^
/nix/store/qrw2pm57j03w61djcwzxww1bg6sigsgp-libcxx-19.1.5-dev/include/c++/v1/__config:688:49: note: expanded from macro '_LIBCPP_DEPRECATED'
  688 | #      define _LIBCPP_DEPRECATED __attribute__((__deprecated__))
      |                                                 ^
2 warnings generated.
[42/47] Building CXX object examples/lsp/CMakeFiles/lsp.dir/lsp.cpp.o
[43/47] Linking CXX executable bin/lsp
[44/47] Building CXX object examples/server/CMakeFiles/server.dir/server.cpp.o
/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/examples/server/server.cpp:680:57: warning: 'tmpnam' is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tmpnam(3), it is highly recommended that you use mkstemp(3) instead. [-Wdeprecated-declarations]
  680 |             const std::string temp_filename_base = std::tmpnam(nullptr);
      |                                                         ^
/nix/store/xaz8wm57948ymrxbjvdfk8mnqli3xvyp-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:186:1: note: 'tmpnam' has been explicitly marked deprecated here
  186 | __deprecated_msg("This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of tmpnam(3), it is highly recommended that you use mkstemp(3) instead.")
      | ^
/nix/store/xaz8wm57948ymrxbjvdfk8mnqli3xvyp-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:200:48: note: expanded from macro '__deprecated_msg'
  200 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
[45/47] Linking CXX executable bin/server
[46/47] Building CXX object examples/talk-llama/CMakeFiles/talk-llama.dir/llama.cpp.o
[47/47] Linking CXX executable bin/talk-llama
buildPhase completed in 1 minutes 32 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: -j8 install
[0/1] Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib/libwhisper.1.7.2.dylib
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib/libwhisper.1.dylib
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib/libwhisper.dylib
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/whisper.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib/cmake/whisper/whisper-config.cmake
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib/cmake/whisper/whisper-version.cmake
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib/pkgconfig/whisper.pc
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib/libggml.dylib
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-cpu.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-alloc.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-backend.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-blas.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-cann.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-cuda.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-kompute.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-metal.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-rpc.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-sycl.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-vulkan.h
-- Installing: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib/libggml.dylib
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-cpu.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-alloc.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-backend.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-blas.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-cann.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-cuda.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-kompute.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-metal.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-rpc.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-sycl.h
-- Up-to-date: /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/include/ggml-vulkan.h
install: creating directory '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin'
'./bin/main' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp'
/private/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/build/bin /private/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/build
'bench' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-bench'
'command' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-command'
'lsp' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-lsp'
'quantize' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-quantize'
'server' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-server'
'stream' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-stream'
'talk-llama' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-talk-llama'
'wchess' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-wchess'
/private/tmp/nix-build-whisper-cpp-1.7.2.drv-2/source/build
'/nix/store/rwjn197xn0iv5hixl7lsq0yci71amkjp-source/models/download-ggml-model.sh' -> '/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/whisper-cpp-download-ggml-model'
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-whisper-cpp-1.7.2.drv-2/ in /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2...
patching script interpreter paths in /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2
/nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin/.whisper-cpp-download-ggml-model-wrapped: interpreter directive changed from "#!/bin/sh" to "/nix/store/45a4hms3bsmk23bzn0g0qfn663izq3f8-bash-5.2p37/bin/sh"
stripping (with command strip and flags -S) in  /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/lib /nix/store/8mlcvcfgnz19k6lv7a23frkhi4966p8j-whisper-cpp-1.7.2/bin
Traceback (most recent call last):
  File "/nix/store/k6zx9v9d72zlgq2bcm7i6y53lih5i2vz-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 435, in <module>
    with open_elf(interpreter_path) as interpreter:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/fpmkmdzgd1q7kqadc7czcjdhjj7bsc0i-python3-3.12.8/lib/python3.12/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/k6zx9v9d72zlgq2bcm7i6y53lih5i2vz-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
    yield ELFFile(stream)
          ^^^^^^^^^^^^^^^
  File "/nix/store/708jxxfvgz9c954nxlwd7iwzmdcwq5dg-python3-3.12.8-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 84, in __init__
    self._identify_file()
  File "/nix/store/708jxxfvgz9c954nxlwd7iwzmdcwq5dg-python3-3.12.8-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 570, in _identify_file
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
  File "/nix/store/708jxxfvgz9c954nxlwd7iwzmdcwq5dg-python3-3.12.8-env/lib/python3.12/site-packages/elftools/common/utils.py", line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File "/nix/store/708jxxfvgz9c954nxlwd7iwzmdcwq5dg-python3-3.12.8-env/lib/python3.12/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match
```
