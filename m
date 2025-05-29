From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: patch bugs involving EM_CACHE permissions
Date: Thu, 29 May 2025 19:31:55 +0000
Message-ID: <411251.c2920380884@nixpkgs.nixlore.dev>
In-Reply-To: <411251@nixpkgs.nixlore.dev>
References: <411251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411251#issuecomment-2920380884
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411251`
Commit: `7101805a348c7eca98ece49bea0d9d202f7089e3`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- faust2csound

  :x: 5 packages failed to build:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

  :white_check_mark: 1 package built:

- emscripten

---

Error logs: `aarch64-darwin`

faust
<pre>  402 |   return __builtin_fpclassify(FP_NAN, FP_INFINITE, FP_NORMAL, FP_SUBNORMAL, FP_ZERO, __x);
      |                                                                             ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:93: CMakeFiles/faust.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:107: CMakeFiles/faust.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxes.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:121: CMakeFiles/faust.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxtype.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:135: CMakeFiles/faust.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/ppbox.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:149: CMakeFiles/faust.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/documentator/doc.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:216: CMakeFiles/faust.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:107: CMakeFiles/dynamiclib.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxes.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:93: CMakeFiles/dynamiclib.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:280: CMakeFiles/dynamiclib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
