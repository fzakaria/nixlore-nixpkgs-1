From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Mon, 23 Nov 2026 15:48:16 +0000
Message-ID: <341596.c7106134025@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-7106134025
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it’s tested against the included META file to be correct.

Done in #352399

> I plan on exposing the min+max supported Kernel versions

let binding `kernelIsCompatible` and `callPackage` param `kernelM{in,ax}SupportedMajorMinor` are not including in `passthru` as for now:
https://github.com/NixOS/nixpkgs/blob/0228ce407f1a9ce2f12261588748953a89ee6f0b/pkgs/os-specific/linux/zfs/generic.nix#L82-L85
https://github.com/NixOS/nixpkgs/blob/0228ce407f1a9ce2f12261588748953a89ee6f0b/pkgs/os-specific/linux/zfs/generic.nix#L395
