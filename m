From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fritzing: 1.0.4 -> 1.0.5
Date: Fri, 17 Oct 2025 21:03:01 +0000
Message-ID: <404723.c3417203581@nixpkgs.nixlore.dev>
In-Reply-To: <404723@nixpkgs.nixlore.dev>
References: <404723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404723#issuecomment-3417203581
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>        > In file included from src/utils/folderutils.cpp:39:
>        > In file included from /nix/store/vqqyd2l7ncbw3m5dlrcyndfl6984w7z6-quazip-1.5-dev/include/QuaZip-Qt6-1.5/quazip/quazip.h:30:
>        > /nix/store/vqqyd2l7ncbw3m5dlrcyndfl6984w7z6-quazip-1.5-dev/include/QuaZip-Qt6-1.5/quazip/quazip_qt_compat.h:18:12: fatal error: 'QtCore5Compat/QTextCodec' file not found
>        >    18 | #  include <QtCore5Compat/QTextCodec>
>        >       |            ^~~~~~~~~~~~~~~~~~~~~~~~~~
>        > 1 error generated.
>        > make[1]: *** [Makefile.Release:17770: ../release64/folderutils.o] Error 1
>        > make[1]: *** Waiting for unfinished jobs....
>        > make[1]: Leaving directory '/private/tmp/nix-build-fritzing-1.0.5.drv-0/source'
>        > make: *** [Makefile:49: release] Error 2
>        For full logs, run 'nix log /nix/store/28brxm47s6v4dbac4qlmqd8qh53v7r9w-fritzing-1.0.5.drv'.
> ```
>
> Quazip <-> Qt5 compat issues?

@NixOS/darwin-maintainers Some help please?
