From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh{,-hpn}: 9.8p1 -> 9.9p1
Date: Sat, 21 Sep 2024 07:00:23 +0000
Message-ID: <343240.c2365034771@nixpkgs.nixlore.dev>
In-Reply-To: <343240@nixpkgs.nixlore.dev>
References: <343240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343240#issuecomment-2365034771
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/blob/ecbb8968002e9c1a516240e7333ffeed71cb91d6/pkgs/README.md#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on **x86-64**
- [x] executables tested on **x86-64**

Not relevant/investigated:

- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

Also checked:

- [x] `nixosTests.openssh` succeeds
- [x] works on some of my machines (used after merging with `nixos-unstable`)

##### Possible improvements

Should we add a hint in the release notes about the removal of DSA signature algorithm?

##### Comments

Looks good, I have no objections, can be merged (with or without addition to release notes).
