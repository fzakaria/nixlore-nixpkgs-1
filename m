From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: 3.7.5 -> 3.8.0
Date: Wed, 25 Jun 2025 18:30:07 +0000
Message-ID: <419140.r2959224919@nixpkgs.nixlore.dev>
In-Reply-To: <419140@nixpkgs.nixlore.dev>
References: <419140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419140#pullrequestreview-2959224919
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/30a61f056ac492e3b7cdcb69c1e6abdcf00e39cf/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on `x86_64-linux`
- [x] any change of upstream are verified
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking onto [upcoming `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/30a61f056ac492e3b7cdcb69c1e6abdcf00e39cf):

- [x] `nixosTests.{lightdm,sddm,xrdp}` build/pass (these seem to use IceWM in one way or another)
- [x] looks OK in qemu
- [x] localization works
- [x] `meta.license` still matches upstream

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
