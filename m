From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: refactor
Date: Mon, 15 Apr 2024 13:03:59 +0000
Message-ID: <299841.rc1565761429@nixpkgs.nixlore.dev>
In-Reply-To: <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
References: <299841@nixpkgs.nixlore.dev> <299841.patch.15837e64e921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299841#discussion_r1565761429
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -4,33 +4,30 @@
>  , ...
>  }:
>  let
> -  inherit (lib) mkDefault mkEnableOption mkIf mkOption mkPackageOption types;
> -
> +  inherit (lib) mkAliasOptionModule mkDefault mkEnableOption mkIf mkOption mkPackageOption mdDoc types;

```suggestion
  inherit (lib) mkAliasOptionModule mkDefault mkEnableOption mkIf mkOption mkPackageOption types;
```
