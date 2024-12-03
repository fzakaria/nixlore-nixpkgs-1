From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Tue, 03 Dec 2024 14:18:40 +0000
Message-ID: <361461.rc1867808080@nixpkgs.nixlore.dev>
In-Reply-To: <361461.patch.5e2d52c43069@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev> <361461.patch.5e2d52c43069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r1867808080
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -45,6 +45,10 @@
>    # Include support for various filesystems and tools to create / manipulate them.
>    boot.supportedFilesystems =
>      [ "btrfs" "cifs" "f2fs" "ntfs" "vfat" "xfs" ] ++
> +    # FIXME: Change the test condition to
> +    # config.boot.kernelPackages.kernel.kernelAtLeast "6.7"
> +    # when bcachefs module no longer defaults to latest kernel

Why does it needs the latest kernel instead of 6.7?
