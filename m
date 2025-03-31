From: "mrBliss" <mrBliss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add option to load pool credentials into kernel keyring
Date: Mon, 31 Mar 2025 08:01:32 +0000
Message-ID: <324918.rc2020569250@nixpkgs.nixlore.dev>
In-Reply-To: <324918.patch.9a1d8f09cfc3@nixpkgs.nixlore.dev>
References: <324918@nixpkgs.nixlore.dev> <324918.patch.9a1d8f09cfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324918#discussion_r2020569250
X-GitHub-Login: mrBliss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -325,6 +325,8 @@ in
>          '';
>        };
> 
> +      useKeyringForCredentials = lib.mkEnableOption "Uses the kernel keyring for encryption credentials with keyname=zfs-<poolame>";

```suggestion
      useKeyringForCredentials = lib.mkEnableOption "Uses the kernel keyring for encryption credentials with keyname=zfs-<poolname>";
```
