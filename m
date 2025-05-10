From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 6.09 -> 6.10.1
Date: Sat, 10 May 2025 16:32:29 +0000
Message-ID: <405613.r2830958496@nixpkgs.nixlore.dev>
In-Reply-To: <405613@nixpkgs.nixlore.dev>
References: <405613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405613#pullrequestreview-2830958496
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/dda3dcd3fe03e991015e9a74b22d35950f264a54/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested on `x86_64-linux`
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More:

- [x] `xscreensaver.tests` builds/passes (in contrast to the update report in the pull request's text)
- [x] screen lock/unlock works when used in Xfce
- [x] account without password works as expected (screensaver starts, but touching keyboard immediatelly unlocks)

(everything tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/dda3dcd3fe03e991015e9a74b22d35950f264a54))

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
