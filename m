From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: enable structuredAttrs
Date: Fri, 11 Dec 2026 16:38:30 +0000
Message-ID: <600042.r6302534535@nixpkgs.nixlore.dev>
In-Reply-To: <600042@nixpkgs.nixlore.dev>
References: <600042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600042#pullrequestreview-6302534535
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/600042/commits/451991efaac0aa388cc2de04ae9c8ca65133899c) onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/f13cc2263db2091fb4650f8029eb334455cbde33). Then tested again after cherry-picking https://github.com/NixOS/nixpkgs/pull/600097 on top of it, together with [the previous update](https://github.com/NixOS/nixpkgs/pull/597439) which hasn't reached `nixos-unstable yet.

- [x] `pkgs{,Cross.{aarch64-multiplatform,musl64},Static,i686Linux}.xterm` build
- [x] `pkgs.xterm.tests` build/pass
- [x] `${pkgsStatic.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` starts and shows window
- [x] `${pkgs.xterm}/bin/xterm` respects color settings in `.Xresources`
- [x] `${pkgs.xterm}/bin/xterm -n my-title` uses proper window name
- [x] `${pkgs.xterm}/bin/xterm python3` starts Python in terminal

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
