From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove linuxPackages.zfs alias
Date: Mon, 27 Jan 2025 15:11:12 +0000
Message-ID: <376115.c2616024106@nixpkgs.nixlore.dev>
In-Reply-To: <376115@nixpkgs.nixlore.dev>
References: <376115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376115#issuecomment-2616024106
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well the upside perhaps is that [your code](https://github.com/zuzeos/zuzeos/blob/5af7f6512f22fea3290e69b23a232020cb696aef/system/spacecore/.nix#L8) that was+is there is unreliable as it doesn’t test against the ZFS actually being used. Use e.g. `kPkgs.${config.boot.zfs.package.kernelModuleAttribute}.meta.broken` as in [the wiki](https://wiki.nixos.org/wiki/ZFS#Selecting_the_latest_ZFS-compatible_Kernel).

my code is from the wiki, btw, i belive
