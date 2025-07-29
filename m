From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clink: init at 2024.12.07-unstable-2026-09-11
Date: Tue, 29 Jul 2025 03:48:05 +0000
Message-ID: <423352.c3130546361@nixpkgs.nixlore.dev>
In-Reply-To: <423352@nixpkgs.nixlore.dev>
References: <423352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423352#issuecomment-3130546361
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423352`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16586109246

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clink

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clink

---

Error logs: `x86_64-darwin`

clink
<pre>/nix/build/nix-build-clink-2024.12.07.drv-5145-1033412443/source/libclink/vimcat/libvimcat/src/colour.h:4:10: fatal error: 'stdbool.h' file not found
    4 | #include <stdbool.h>
      |          ^~~~~~~~~~~
1 error generated.
In file included from /nix/build/nix-build-clink-2024.12.07.drv-5145-1033412443/source/libclink/vimcat/libvimcat/src/buffer.c:2:
/nix/build/nix-build-clink-2024.12.07.drv-5145-1033412443/source/libclink/vimcat/libvimcat/src/debug.h:5:10: fatal error: 'stdbool.h' file not found
    5 | #include <stdbool.h>
      |          ^~~~~~~~~~~
make[2]: *** [libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/build.make:102: libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/src/colour.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 error generated.
make[2]: *** [libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/build.make:88: libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/src/buffer.c.o] Error 1
In file included from /nix/build/nix-build-clink-2024.12.07.drv-5145-1033412443/source/libclink/vimcat/libvimcat/src/debug.c:1:
/nix/build/nix-build-clink-2024.12.07.drv-5145-1033412443/source/libclink/vimcat/libvimcat/src/debug.h:5:10: fatal error: 'stdbool.h' file not found
    5 | #include <stdbool.h>
      |          ^~~~~~~~~~~
1 error generated.
make[2]: *** [libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/build.make:116: libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/src/debug.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:398: libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- clink

---

Error logs: `aarch64-darwin`

clink
<pre>/nix/build/nix-build-clink-2024.12.07.drv-4937-2222086412/source/libclink/vimcat/libvimcat/src/debug.h:5:10: fatal error: 'stdbool.h' file not found
    5 | #include <stdbool.h>
      |          ^~~~~~~~~~~
1 error generated.
make[2]: *** [libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/build.make:88: libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/src/buffer.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/nix/build/nix-build-clink-2024.12.07.drv-4937-2222086412/source/test/libclang-ls/main.c:12:10: fatal error: 'clang-c/Index.h' file not found
   12 | #include <clang-c/Index.h>
      |          ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [test/libclang-ls/CMakeFiles/libclang-ls.dir/build.make:79: test/libclang-ls/CMakeFiles/libclang-ls.dir/main.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:495: test/libclang-ls/CMakeFiles/libclang-ls.dir/all] Error 2
In file included from /nix/build/nix-build-clink-2024.12.07.drv-4937-2222086412/source/libclink/vimcat/libvimcat/src/colour.c:1:
/nix/build/nix-build-clink-2024.12.07.drv-4937-2222086412/source/libclink/vimcat/libvimcat/src/colour.h:4:10: fatal error: 'stdbool.h' file not found
    4 | #include <stdbool.h>
      |          ^~~~~~~~~~~
1 error generated.
make[2]: *** [libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/build.make:102: libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/src/colour.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:398: libclink/vimcat/libvimcat/CMakeFiles/libvimcat.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
