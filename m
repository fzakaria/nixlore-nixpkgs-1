From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 14:18:02 +0000
Message-ID: <386368.c2692754151@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2692754151
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consider putting /nixos/modules/system/boot/loader/limine in ci/OWNERS, and maybe ask limine package maintainers (@ phip1611 @ surfaceflinger and me) if they'd be interested in maintaining the nixos option too. Personally I'm interested in helping maintain this option if that's fine.

I don't really have time to "officially" maintain this, but I'll definitely switch over to this once it's merged because I'd love to have a NixOS install that boots on both UEFI and BIOS because I binge-build coreboot with different configs. If something breaks and is trivial to fix then I'll try to open a PR but that's it.
