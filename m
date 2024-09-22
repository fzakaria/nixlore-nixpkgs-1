From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Sun, 22 Sep 2024 12:50:54 +0000
Message-ID: <341596.c2366772687@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2366772687
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The alternative of manually specifying versions always meant increased maintenance overhead for the ZFS maintainers and I think it's clear that they don't want to keep doing it but I can't speak for them.

ZFS maintainer still need to specify compatible version bounds because zfs is build for multiple kernel versions. There is no maintenance increase coming from this. But I guess I am tired of having these things change all the time anyway. Once copied in I probably never need to touch it again. Everyone that needs it can pull it from srvos.nixosModules.mixins-latest-zfs-kernel: https://github.com/nix-community/srvos/pull/516
