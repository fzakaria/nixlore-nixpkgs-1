From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:21:58 +0000
Message-ID: <335631.rc1735305473@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.7e25c525fe8a@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.7e25c525fe8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735305473
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
> @@ -60,44 +58,44 @@ in
> [...]
>      };
>  
> -    disable = mkOption {
> -      type = types.listOf types.str;
> -      description = "Do not deploy packaged components and delete any deployed components.";
> +    disable = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      description = "Do not deploy packaged components and delete lib.any deployed components.";

Revert
