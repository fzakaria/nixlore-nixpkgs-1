From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 2.2.1
Date: Sat, 07 Sep 2024 05:26:44 +0000
Message-ID: <340257.c2335049757@nixpkgs.nixlore.dev>
In-Reply-To: <340257@nixpkgs.nixlore.dev>
References: <340257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340257#issuecomment-2335049757
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently stuck getting this error:
```
┃        > /build/source/QtScrcpy/util/mousetap/xmousetap.cpp: In function 'void find_grab_window_recursive(xcb_connection_t*, xcb_window_t, QRect, int16_t, int16_t, xcb_window_t*, uint32_t*)':
┃        > /build/source/QtScrcpy/util/mousetap/xmousetap.cpp:34:57: error: comparison of integer expressions of different signedness: 'int' and 'uint32_t' {aka 'unsigned int'} [-Werror=sign-compare]
┃        >    34 |             if (!*grab_window || gg->width * gg->height <= *grab_window_size) {
┃        >       |                                  ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
┃        > At global scope:
┃        > cc1plus: note: unrecognized command-line option '-Wno-nested-anon-types' may have been intended to silence earlier diagnostics
┃        > cc1plus: all warnings being treated as errors
┃        > make[2]: *** [QtScrcpy/CMakeFiles/QtScrcpy.dir/build.make:248: QtScrcpy/CMakeFiles/QtScrcpy.dir/util/mousetap/xmousetap.cpp.o] Error 1
┃        > make[2]: *** Waiting for unfinished jobs....
┃        > make[1]: *** [CMakeFiles/Makefile2:121: QtScrcpy/CMakeFiles/QtScrcpy.dir/all] Error 2
┃        > make: *** [Makefile:91: all] Error 2
┃        For full logs, run 'nix log /nix/store/q5h1dib9s3pqx1473fl02a9yvfp0av9w-qt-scrcpy-2.2.1.drv'.
```
