From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: specify that mebibytes are used when it's ambiguous
Date: Fri, 11 Jul 2025 11:57:25 +0000
Message-ID: <424169.rc2200530023@nixpkgs.nixlore.dev>
In-Reply-To: <424169.rc2199029861@nixpkgs.nixlore.dev>
References: <424169@nixpkgs.nixlore.dev> <424169.rc2199029861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424169#discussion_r2200530023
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-multi-disk-zfs-image.nix b/nixos/lib/make-multi-disk-zfs-image.nix
> @@ -30,10 +30,10 @@
>    # The NixOS configuration to be installed onto the disk image.
>    config,
>  
> -  # size of the FAT boot disk, in megabytes.
> +  # size of the FAT boot disk in MiB (1024*1024 bytes)
>    bootSize ? 1024,

Can you explain your reasoning? To my knowledge, no options in Nixpkgs/NixOS include file size units in their names.
