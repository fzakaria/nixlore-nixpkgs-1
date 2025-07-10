From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxsqlite3: 4.10.8 -> 4.10.9
Date: Thu, 10 Jul 2025 14:00:56 +0000
Message-ID: <423973.c3057591133@nixpkgs.nixlore.dev>
In-Reply-To: <423973@nixpkgs.nixlore.dev>
References: <423973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423973#issuecomment-3057591133
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423973 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16196660251

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- lenmus
- mmex
- wxsqlite3
- wxsqliteplus

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- lenmus
- mmex
- wxsqlite3
- wxsqliteplus

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lenmus

  :white_check_mark: 3 packages built:

- mmex
- wxsqlite3
- wxsqliteplus

---

Error logs: `x86_64-darwin`

lenmus
<pre>[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_calligrapher.cpp.o
/nix/build/nix-build-lenmus-6.0.1.drv-0/source/lomse/trunk/src/parser/mnx/lomse_mnx_analyser.cpp:4263:10: warning: variable 'fErrors' set but not used [-Wunused-but-set-variable]
 4263 |     bool fErrors = false;
      |          ^
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o
[ 97%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_storage.cpp.o
[ 97%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_renderer.cpp.o
[ 98%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/score/lomse_score_iterator.cpp.o
/nix/build/nix-build-lenmus-6.0.1.drv-0/source/lomse/trunk/src/render/lomse_font_freetype.cpp:140:14: warning: variable 'len' set but not used [-Wunused-but-set-variable]
  140 |     unsigned len = 0;
      |              ^
/nix/build/nix-build-lenmus-6.0.1.drv-0/source/lomse/trunk/src/render/lomse_font_freetype.cpp:203:31: error: assigning to 'char *' from 'unsigned char *' converts between pointers to integer types where one is of the unique plain 'char' type and the other is not
  203 |         tags  = outline.tags  + first;
      |                 ~~~~~~~~~~~~~~^~~~~~~
1 warning and 1 error generated.
make[2]: *** [CMakeFiles/lenmus.dir/build.make:3313: CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:155: CMakeFiles/lenmus.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- lenmus

  :white_check_mark: 3 packages built:

- mmex
- wxsqlite3
- wxsqliteplus

---

Error logs: `aarch64-darwin`

lenmus
<pre>[ 95%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/platform/lomse_linux.cpp.o
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_bitmap_drawer.cpp.o
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_calligrapher.cpp.o
/nix/build/nix-build-lenmus-6.0.1.drv-0/source/lomse/trunk/src/parser/mnx/lomse_mnx_analyser.cpp:4263:10: warning: variable 'fErrors' set but not used [-Wunused-but-set-variable]
 4263 |     bool fErrors = false;
      |          ^
[ 96%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o
[ 97%] Building CXX object CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_storage.cpp.o
/nix/build/nix-build-lenmus-6.0.1.drv-0/source/lomse/trunk/src/render/lomse_font_freetype.cpp:140:14: warning: variable 'len' set but not used [-Wunused-but-set-variable]
  140 |     unsigned len = 0;
      |              ^
/nix/build/nix-build-lenmus-6.0.1.drv-0/source/lomse/trunk/src/render/lomse_font_freetype.cpp:203:31: error: assigning to 'char *' from 'unsigned char *' converts between pointers to integer types where one is of the unique plain 'char' type and the other is not
  203 |         tags  = outline.tags  + first;
      |                 ~~~~~~~~~~~~~~^~~~~~~
1 warning and 1 error generated.
make[2]: *** [CMakeFiles/lenmus.dir/build.make:3313: CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:155: CMakeFiles/lenmus.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
