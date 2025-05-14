From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse3: 3.16.2 -> 3.17.2
Date: Wed, 14 May 2025 17:18:42 +0000
Message-ID: <398500.r2840953064@nixpkgs.nixlore.dev>
In-Reply-To: <398500@nixpkgs.nixlore.dev>
References: <398500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398500#pullrequestreview-2840953064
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
- [ ] executables tested on ARCHITECTURE
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

##### Comments

I did a quick test after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/d89fc19e405cb2d55ce7cc114356846a0ee5e956): I build `sshfs-fuse` and used it to mount a remote machine and to read and write some files.  That worked fine.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
