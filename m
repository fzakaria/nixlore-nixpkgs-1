From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 399 -> 400
Date: Sat, 21 Jun 2025 11:12:00 +0000
Message-ID: <417142.r2947737987@nixpkgs.nixlore.dev>
In-Reply-To: <417142@nixpkgs.nixlore.dev>
References: <417142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417142#pullrequestreview-2947737987
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/08f22084e6085d19bcfb4be30d1ca76ecb96fe54/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/08f22084e6085d19bcfb4be30d1ca76ecb96fe54):

- [x] `xterm.tests` build/pass
- [x] quick test: xterm works fine, respects color settings in `.Xresources`

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
