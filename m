From: "timower" <timower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pseudo
Date: Fri, 11 Apr 2025 08:51:19 +0000
Message-ID: <263934.c2796265315@nixpkgs.nixlore.dev>
In-Reply-To: <263934@nixpkgs.nixlore.dev>
References: <263934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263934#issuecomment-2796265315
X-GitHub-Login: timower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking into this because `fakeroot` doesn't work for `mkfs.btrfs` which breaks `make-btrfs-fs.nix`.
https://bugs-devel.debian.org/cgi-bin/bugreport.cgi?bug=1081976

Pseudo also doesn't work, but has an open patch set to fix that:
https://patchwork.yoctoproject.org/project/yocto/list/?series=33401

With the above changes I got `make-btrfs-fs.nix` working again.
