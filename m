From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Fri, 24 Nov 2023 14:07:40 +0000
Message-ID: <269452.rc1404391188@nixpkgs.nixlore.dev>
In-Reply-To: <269452.patch.e04c0b0d99fb@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.patch.e04c0b0d99fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1404391188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -203,18 +204,26 @@ in
>  
>    imports = [
>      (mkRemovedOptionModule [ "boot" "zfs" "enableLegacyCrypto" ] "The corresponding package was removed from nixpkgs.")
> +    # Introduce me in 24.05.
> +    # (mkRemovedOptionModule [ "boot" "zfs" "enableUnstable" ] "`boot.zfs.enableUnstable` was replaced by `boot.zfs.package` where you can specify `pkgs.zfsUnstable` to track the unstable ZFS.")

Can we put this into an extra commit and not backport it?
