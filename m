From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.broadcom_sta: add fixes, patches for kernel 6.15, and security notices
Date: Mon, 14 Jul 2025 23:22:09 +0000
Message-ID: <421163.c3071317634@nixpkgs.nixlore.dev>
In-Reply-To: <421163@nixpkgs.nixlore.dev>
References: <421163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421163#issuecomment-3071317634
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais, I would be up for that, but to be honest I don't really see a reason to exempt the update? Kernel 6.15 [is still in nixos-25.05](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/os-specific/linux/kernel/kernels-org.json#L38-L41) and broadcom_sta still fails to build for it on 25.05, so the new patches would still be needed. (If we're talking about 24.11 then some more work would be needed but broadcom_sta still fails for kernel 6.15)
