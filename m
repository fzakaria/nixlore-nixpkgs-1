From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sov: adopt and nixfmt-rfc-style
Date: Sun, 03 Nov 2024 19:55:03 +0000
Message-ID: <342841.r2411932796@nixpkgs.nixlore.dev>
In-Reply-To: <342841@nixpkgs.nixlore.dev>
References: <342841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342841#pullrequestreview-2411932796
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ofborg build fails for Mac
```
> [52/125] Compiling C object sov.p/src_kinetic_ui_ku_connector_wayland.c.o
> FAILED: sov.p/src_kinetic_ui_ku_connector_wayland.c.o
> clang -Isov.p -I. -I.. -I../src/mt_math -I../src/mt_core -I../src/kinetic_ui -I../src/kinetic_ui/egl -I../src/kinetic_ui/handler -I../src/kinetic_ui/texture -I../src/sov -I../src/mt_core_ext -I/nix/store/4sab8cjjn6m7f54hr0ay22g8ym2b810j-wayland-1.23.1-dev/include -I/nix/store/i5zfm1vbiw6b5yjhgq7cpmfbjglj6dxl-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/4cfmry9jix68f315fzvr5arrwjp63php-freetype-2.13.2-dev/include/freetype2 -I/nix/store/js42yl78d8d4xriz81xkj5vah9lcmrmq-libglvnd-1.7.0-dev/include -I/nix/store/gr8kxqrgvajx66n3p0pqymf2mji60kxy-libxkbcommon-1.7.0-dev/include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Wpedantic -std=gnu99 '-DPKG_DATADIR="/nix/store/7sxm5i5fn996vgychk8azkfhrf56wsmc-sov-0.94/share/sov"' '-DSOV_VERSION="0.93"' -Wno-unused-parameter -MD -MQ sov.p/src_kinetic_ui_ku_connector_wayland.c.o -MF sov.p/src_kinetic_ui_ku_connector_wayland.c.o.d -o sov.p/src_kinetic_ui_ku_connector_wayland.c.o -c ../src/kinetic_ui/ku_connector_wayland.c
> ../src/kinetic_ui/ku_connector_wayland.c:21:10: fatal error: 'sys/timerfd.h' file not found
> #include <sys/timerfd.h>
>          ^~~~~~~~~~~~~~~
> 1 error generated.
> ninja: build stopped: subcommand failed.
```
