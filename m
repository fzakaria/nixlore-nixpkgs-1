From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Emscripten: node_modules fix, cache location fix.
Date: Thu, 29 May 2025 15:58:27 +0000
Message-ID: <411979.c2919857820@nixpkgs.nixlore.dev>
In-Reply-To: <411979@nixpkgs.nixlore.dev>
References: <411979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411979#issuecomment-2919857820
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411979`
Commit: `66419ae193b7e2b36688806d17e9b61ace890096`

---
### `aarch64-darwin`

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
<pre>      |                                                                             ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
make[1]: *** [CMakeFiles/Makefile2:472: http/CMakeFiles/httpdynamic.dir/all] Error 2
20 errors generated.
make[2]: *** [osc/CMakeFiles/oscdynamic.dir/build.make:107: osc/CMakeFiles/oscdynamic.dir/tmp/nix-build-faust-2.79.3.drv-0/source/architecture/osclib/faust/src/lib/OSCRegexp.cpp.o] Error 1
20 errors generated.
make[2]: *** [osc/CMakeFiles/oscstatic.dir/build.make:93: osc/CMakeFiles/oscstatic.dir/tmp/nix-build-faust-2.79.3.drv-0/source/architecture/osclib/faust/src/lib/OSCFError.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:376: osc/CMakeFiles/oscstatic.dir/all] Error 2
20 errors generated.
make[2]: *** [osc/CMakeFiles/oscdynamic.dir/build.make:93: osc/CMakeFiles/oscdynamic.dir/tmp/nix-build-faust-2.79.3.drv-0/source/architecture/osclib/faust/src/lib/OSCFError.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:408: osc/CMakeFiles/oscdynamic.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/staticlib.dir/build.make:93: CMakeFiles/staticlib.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:93: CMakeFiles/faust.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:216: CMakeFiles/faust.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/staticlib.dir/build.make:107: CMakeFiles/staticlib.dir/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxes.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:248: CMakeFiles/staticlib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
