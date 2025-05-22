From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: autoUpgrade: allow disabling flake upgrades
Date: Thu, 22 May 2025 03:13:24 +0000
Message-ID: <409185.rc2101536834@nixpkgs.nixlore.dev>
In-Reply-To: <409185.patch.0d14c3cc5b94@nixpkgs.nixlore.dev>
References: <409185@nixpkgs.nixlore.dev> <409185.patch.0d14c3cc5b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409185#discussion_r2101536834
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -61,6 +61,17 @@ in
>          '';
>        };
>  
> +      upgrade = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        example = "false";

why not
```suggestion
        example = false;
```
