From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Sun, 03 Aug 2025 17:57:51 +0000
Message-ID: <352399.c3148602594@nixpkgs.nixlore.dev>
In-Reply-To: <352399@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#issuecomment-3148602594
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall This PR has dropped support for ZFS on Linux 6.15, which had been previously working. OpenZFS officially supports 6.15:

https://endoflife.date/openzfs

I think the value of `kernelMaxSupportedMajorMinor` should have been `6.16` here:

https://github.com/amarshall/nixpkgs/blob/5d2750268b5a9464354645382d5a9d63ac0ec09f/pkgs/os-specific/linux/zfs/unstable.nix#L13
