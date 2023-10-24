From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsound: enable introspection/vala when cross compiled
Date: Tue, 24 Oct 2023 13:18:21 +0000
Message-ID: <263107.c1777189290@nixpkgs.nixlore.dev>
In-Reply-To: <263107@nixpkgs.nixlore.dev>
References: <263107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263107#issuecomment-1777189290
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures from my side look unrelated (nixos-icons fails to build here):

```
https://cache.nixos.org/fh54a9mjy598cagglf7rzkiqkj1mkyf0.narinfo
https://cache.nixos.org/nar/0m6fnpxlkcg0y09qa0fxs9kavfakfl19rnhx1ls7v0zsj3vqdlzq.nar.xz
https://cache.nixos.org/43nglpyy7ippgm99x44wcnw6bzash57f.narinfo
https://nix-community.cachix.org/43nglpyy7ippgm99x44wcnw6bzash57f.narinfo
https://tum-dse.cachix.org/43nglpyy7ippgm99x44wcnw6bzash57f.narinfo
unpacking sources
unpacking source archive /nix/store/fh54a9mjy598cagglf7rzkiqkj1mkyf0-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash DESTDIR=/nix/store/43nglpyy7ippgm99x44wcnw6bzash57f-nixos-icons-2021-02-24 prefix=
make -C icons
make[1]: Entering directory '/build/source/icons'
convert -background none -resize 16x16 ../logo/nix-snowflake.svg 16x16/apps/nix-snowflake.png
convert: time limit exceeded `../logo/nix-snowflake.svg' @ fatal/cache.c/GetImagePixelCache/1707.
make[1]: *** [Makefile:22: 16x16/apps/nix-snowflake.png] Error 1
make[1]: Leaving directory '/build/source/icons'
make: *** [Makefile:14: icons] Error 2
```
