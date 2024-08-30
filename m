From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 2
Date: Fri, 30 Aug 2024 00:00:26 +0000
Message-ID: <335618.rc1737517734@nixpkgs.nixlore.dev>
In-Reply-To: <335618.patch.57c0e18882ad@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev> <335618.patch.57c0e18882ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618#discussion_r1737517734
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
> @@ -84,68 +81,68 @@ in
> [...]
> -        type = types.attrsOf types.attrs;
> +        type = lib.types.attrsOf lib.types.attrs;
>        };
>  
> -      components = mkOption {
> -        description = "An attribute set in which each key represents a container and each value an attribute set in which each key represents a component and each value a derivation constructing its initial state";
> +      components = lib.mkOption {
> +        description = "An attribute set in which each key represents a container and each value an attribute set in which each key represents a component and each value a derivation lib.constructing its initial state";

revert
