From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Sun, 16 Feb 2025 06:19:16 +0000
Message-ID: <367248.c2661272350@nixpkgs.nixlore.dev>
In-Reply-To: <367248@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#issuecomment-2661272350
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the build command and output of the above `nixpkgs-review`: 

```console
$ nix build --file /nix/store/jf94kgp779nwfdazzsnxhdd8rnb1x4ny-nixpkgs-review-3.1.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/lafrenierejm/.cache/nixpkgs-review/pr-367248/nixpkgs nixpkgs-o
error: builder for '/nix/store/vdclldg44pj30srj4jrsza77j8cv4h7p-lesstif-0.95.2.drv' failed with exit code 2;
       last 25 log lines:
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I. -I../../include -I../../include/Motif-2.1 -I../../include/Motif-2.1 -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2 -g -O2 -c BaseClass.c  -fPIC -DPIC -o .libs/BaseClass.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ../../libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I../../include  -I../../include/Motif-2.1 -I../../include/Motif-2.1  -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2  -g -O2 -c -o BulletinBoard.lo BulletinBoard.c
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I. -I../../include -I../../include/Motif-2.1 -I../../include/Motif-2.1 -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2 -g -O2 -c BulletinBoard.c  -fPIC -DPIC -o .libs/BulletinBoard.o
       > BulletinBoard.c:321:37: warning: initialization discards 'const' qualifier from pointer target type []
       >   321 |         /* tm_table              */ _XmBulletinB_defaultTranslations,
       >       |                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ../../libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I../../include  -I../../include/Motif-2.1 -I../../include/Motif-2.1  -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2  -g -O2 -c -o Cache.lo Cache.c
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I. -I../../include -I../../include/Motif-2.1 -I../../include/Motif-2.1 -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2 -g -O2 -c Cache.c  -fPIC -DPIC -o .libs/Cache.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ../../libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I../../include  -I../../include/Motif-2.1 -I../../include/Motif-2.1  -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2  -g -O2 -c -o CascadeB.lo CascadeB.c
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I. -I../../include -I../../include/Motif-2.1 -I../../include/Motif-2.1 -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2 -g -O2 -c CascadeB.c  -fPIC -DPIC -o .libs/CascadeB.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ../../libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I../../include  -I../../include/Motif-2.1 -I../../include/Motif-2.1  -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2  -g -O2 -c -o CascadeBG.lo CascadeBG.c
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I. -I../../include -I../../include/Motif-2.1 -I../../include/Motif-2.1 -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2 -g -O2 -c CascadeBG.c  -fPIC -DPIC -o .libs/CascadeBG.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ../../libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I../../include  -I../../include/Motif-2.1 -I../../include/Motif-2.1  -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2  -g -O2 -c -o Command.lo Command.c
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I. -I../../include -I../../include/Motif-2.1 -I../../include/Motif-2.1 -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2 -g -O2 -c Command.c  -fPIC -DPIC -o .libs/Command.o
       > /nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash ../../libtool --tag=CC --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I../../include  -I../../include/Motif-2.1 -I../../include/Motif-2.1  -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2  -g -O2 -c -o CutPaste.lo CutPaste.c
       > libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I. -I../../include -I../../include/Motif-2.1 -I../../include/Motif-2.1 -I/nix/store/9f70v16k4l89g7hfwkyl0gz8hg7ac1qb-freetype-2.13.3-dev/include/freetype2 -g -O2 -c CutPaste.c  -fPIC -DPIC -o .libs/CutPaste.o
       > CutPaste.c: In function '_XmClipboardReplaceItem':
       > CutPaste.c:1031:25: error: assignment to 'long int *' from incompatible pointer type 'char *' []
       >  1031 |             convert_buf = XtMalloc(len * sizeof(long));
       >       |                         ^
       > make[2]: *** [Makefile:477: CutPaste.lo] Error 1
       > make[2]: Leaving directory '/build/lesstif-0.95.2/lib/Xm-2.1'
       > make[1]: *** [Makefile:312: all-recursive] Error 1
       > make[1]: Leaving directory '/build/lesstif-0.95.2/lib'
       > make: *** [Makefile:397: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/vdclldg44pj30srj4jrsza77j8cv4h7p-lesstif-0.95.2.drv'.
error: 1 dependencies of derivation '/nix/store/vpyrx5agh1s49f0khmpdcwflmdn8q89s-gildas-20241201_a.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xlzv7ky2d3car96x270bh7mc9l4ga08c-imager-4.4-01.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2a29xsxwp6cby4zgf51p9ahwpzm7c1s8-review-shell.drv' failed to build
```
