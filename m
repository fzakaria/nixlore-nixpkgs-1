From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.7.4 -> 2.7.5
Date: Sun, 22 Sep 2024 08:08:45 +0000
Message-ID: <340466.c2365944524@nixpkgs.nixlore.dev>
In-Reply-To: <340466@nixpkgs.nixlore.dev>
References: <340466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340466#issuecomment-2365944524
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/blob/ecbb8968002e9c1a516240e7333ffeed71cb91d6/pkgs/README.md#package-updates

##### Reviewed points

I tested these after applying the commit on top of a recent `nixos-unstable` (`c04d5652cfa9742b1d519688f65d1bbccea9eb7e`)

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on **x86-64**
- [x] executables tested on **x86-64**

Not relevant/investigated:

- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

Also checked:

- [x] `cryptsetup.tests` succeeds
- [x] sub-commands `luksFormat`, `luksDump`, `luksOpen`, `luksOpen`, `luksAddKey`, `luksKillSlot` are all working as expected (tested with luks2 volumes)

##### Comments

Looks good, I approve!
