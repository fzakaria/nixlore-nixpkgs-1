From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xterm: 397 -> 399
Date: Wed, 14 May 2025 17:49:34 +0000
Message-ID: <398215.r2841032575@nixpkgs.nixlore.dev>
In-Reply-To: <398215@nixpkgs.nixlore.dev>
References: <398215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398215#pullrequestreview-2841032575
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/d89fc19e405cb2d55ce7cc114356846a0ee5e956/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More (tested after cherry-picking both commits onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/d89fc19e405cb2d55ce7cc114356846a0ee5e956)):

- [x] `xterm.tests` build/pass
- [x] quick test: xterm works fine, respects color settings in `.Xresources`

##### Comments

`nixfmt` check complains, but when I run `nix-shell --run 'nixfmt pkgs/by-name/xt/xterm/package.nix'`, nothing is changed.  So it seems alright.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
