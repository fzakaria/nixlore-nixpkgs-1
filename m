From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: export miniaudio header
Date: Sat, 31 May 2025 22:24:56 +0000
Message-ID: <411069.c2925880499@nixpkgs.nixlore.dev>
In-Reply-To: <411069@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069#issuecomment-2925880499
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411069`
Commit: `0b3e4f1dd3d3a65f58a3d79cb08f69090ccc97dc`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- home-assistant-component-tests.apple_tv
- ja2-stracciatella
- python312Packages.miniaudio
- python312Packages.miniaudio.dist
- python312Packages.pyatv
- python312Packages.pyatv.dist
- python313Packages.miniaudio
- python313Packages.miniaudio.dist
- python313Packages.pyatv
- python313Packages.pyatv.dist

  :white_check_mark: 1 package built:

- miniaudio

---

Error logs: `x86_64-linux`

ja2-stracciatella
<pre>-- Installing: /build/source/build/lib-string_theory/include/string_theory/format
-- Installing: /build/source/build/lib-string_theory/include/string_theory/iostream
-- Installing: /build/source/build/lib-string_theory/include/string_theory/stdio
-- Installing: /build/source/build/lib-string_theory/include/string_theory/string
-- Installing: /build/source/build/lib-string_theory/include/string_theory/string_stream
-- Installing: /build/source/build/lib-string_theory/include/string_theory/utf_conversion
-- Installing: /build/source/build/lib-string_theory/lib/cmake/string_theory/string_theory-config.cmake
-- Installing: /build/source/build/lib-string_theory/lib/cmake/string_theory/string_theory-config-version.cmake
-- Installing: /build/source/build/lib-string_theory/lib/cmake/string_theory/string_theory-targets.cmake
[100%] Completed 'string_theory'
[100%] Built target string_theory
-- </string_theory>
-- Using system miniaudio
-- Looking for C++ include miniaudio.h
-- Looking for C++ include miniaudio.h - not found
CMake Error at dependencies/lib-miniaudio/CMakeLists.txt:16 (message):
  miniaudio.h not found

-- Configuring incomplete, errors occurred!</pre>

python312Packages.miniaudio
<pre>!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib.linux-x86_64-cpython-312
copying miniaudio.py -> build/lib.linux-x86_64-cpython-312
running build_ext
generating cffi module 'build/temp.linux-x86_64-cpython-312/_miniaudio.c'
creating build/temp.linux-x86_64-cpython-312
building '_miniaudio' extension
creating build/temp.linux-x86_64-cpython-312/build/temp.linux-x86_64-cpython-312
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/qizipyz9y17nr4w4gmxvwd3x4k0bp2rh-libxcrypt-4.4.38/include -fPIC -DMA_NO_GENERATION=1 -DMA_NO_ENCODING=1 -DMA_NO_RESOURCE_MANAGER=1 -DMA_NO_NODE_GRAPH=1 -DMA_NO_ENGINE=1 -I/build/source -I/build/source -I/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/include/python3.12 -c build/temp.linux-x86_64-cpython-312/_miniaudio.c -o build/temp.linux-x86_64-cpython-312/build/temp.linux-x86_64-cpython-312/_miniaudio.o -g1 -O3 -ffast-math
build/temp.linux-x86_64-cpython-312/_miniaudio.c:579:14: fatal error: miniaudio/extras/stb_vorbis.c: No such file or directory
  579 |     #include "miniaudio/extras/stb_vorbis.c"
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
error: command '/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/gcc' failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.miniaudio
<pre>!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib.linux-x86_64-cpython-313
copying miniaudio.py -> build/lib.linux-x86_64-cpython-313
running build_ext
generating cffi module 'build/temp.linux-x86_64-cpython-313/_miniaudio.c'
creating build/temp.linux-x86_64-cpython-313
building '_miniaudio' extension
creating build/temp.linux-x86_64-cpython-313/build/temp.linux-x86_64-cpython-313
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/qizipyz9y17nr4w4gmxvwd3x4k0bp2rh-libxcrypt-4.4.38/include -fPIC -DMA_NO_GENERATION=1 -DMA_NO_ENCODING=1 -DMA_NO_RESOURCE_MANAGER=1 -DMA_NO_NODE_GRAPH=1 -DMA_NO_ENGINE=1 -I/build/source -I/build/source -I/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/include/python3.13 -c build/temp.linux-x86_64-cpython-313/_miniaudio.c -o build/temp.linux-x86_64-cpython-313/build/temp.linux-x86_64-cpython-313/_miniaudio.o -g1 -O3 -ffast-math
build/temp.linux-x86_64-cpython-313/_miniaudio.c:579:14: fatal error: miniaudio/extras/stb_vorbis.c: No such file or directory
  579 |     #include "miniaudio/extras/stb_vorbis.c"
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
error: command '/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/gcc' failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
