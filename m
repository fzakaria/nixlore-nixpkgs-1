From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-generate-config: add --flake option
Date: Thu, 06 Feb 2025 12:19:48 +0000
Message-ID: <379750.rc1944627449@nixpkgs.nixlore.dev>
In-Reply-To: <379750.r2598510181@nixpkgs.nixlore.dev>
References: <379750@nixpkgs.nixlore.dev> <379750.r2598510181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379750#discussion_r1944627449
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -176,6 +195,24 @@ let
> [...]
> +      default = defaultFlakeTemplate;
> +      description = ''
> +        The NixOS module that `nixos-generate-config`
> +        saves to `/etc/nixos/flake.nix` if --flake is set.
> +
> +        This is an internal option. No backward compatibility is guaranteed.
> +        Use at your own risk!
> +

Nit: this is probably superfluous, internal options don't even appear in the docs, so if someone found out about it, they are already looking at the code
