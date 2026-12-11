From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 413 -> 414
Date: Fri, 11 Dec 2026 16:38:25 +0000
Message-ID: <600097.r6302533364@nixpkgs.nixlore.dev>
In-Reply-To: <600097@nixpkgs.nixlore.dev>
References: <600097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600097#pullrequestreview-6302533364
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/f13cc2263db2091fb4650f8029eb334455cbde33/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/600097/commits/97bde840c47d3bcb249caff68113f158d3ebf5d2) onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/f13cc2263db2091fb4650f8029eb334455cbde33), together with [the previous update](https://github.com/NixOS/nixpkgs/pull/597439) which hasn't reached `nixos-unstable` yet.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build  (*too many*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More (these were also tested after cherry-picking https://github.com/NixOS/nixpkgs/pull/600042 on top of the pull request at hand):

- [x] license still matches upstream
- [x] `pkgs{,Cross.{aarch64-multiplatform,musl64},Static,i686Linux}.xterm` build
- [x] `pkgs.xterm.tests` build/pass
- [x] `${pkgsStatic.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` respects color settings in `.Xresources`
- [x] `${pkgs.xterm}/bin/xterm -n my-title` uses proper window name
- [x] `${pkgs.xterm}/bin/xterm python3` starts Python in terminal

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
