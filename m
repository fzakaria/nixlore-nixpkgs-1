From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 7.1.6a -> 7.1.8
Date: Sat, 26 Apr 2025 20:03:20 +0000
Message-ID: <400278.r2796404963@nixpkgs.nixlore.dev>
In-Reply-To: <400278@nixpkgs.nixlore.dev>
References: <400278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400278#pullrequestreview-2796404963
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/f771eb401a46846c1aebd20552521b233dd7e18b/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [ ] executables tested on ARCHITECTURE
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

##### Comments

After cherry-picking the commit onto the [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/f771eb401a46846c1aebd20552521b233dd7e18b), I prepared a network boot image with NixOS (with the new vbox guest additions, and X11/Plasma5) and booted the image inside the new virtualbox host version on a NixOS.  Works all nice for me!

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
