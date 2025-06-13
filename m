From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfs_2_2: 2.2.7 -> 2.2.8
Date: Fri, 13 Jun 2025 12:37:55 +0000
Message-ID: <416236.rc2145006397@nixpkgs.nixlore.dev>
In-Reply-To: <416236.rc2143797964@nixpkgs.nixlore.dev>
References: <416236@nixpkgs.nixlore.dev> <416236.rc2143797964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416236#discussion_r2145006397
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/2_2.nix b/pkgs/os-specific/linux/zfs/2_2.nix
> @@ -18,16 +14,20 @@ callPackage ./generic.nix args {
>    kernelCompatible = kernel: kernel.kernelOlder "6.13";

Friendly reminder that https://github.com/NixOS/nixpkgs/pull/352399 would help automate this :slightly_smiling_face:
