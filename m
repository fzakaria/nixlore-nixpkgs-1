From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-generate-config: add --flake option
Date: Wed, 12 Feb 2025 04:03:59 +0000
Message-ID: <379750.rc1951945390@nixpkgs.nixlore.dev>
In-Reply-To: <379750.rc1944627449@nixpkgs.nixlore.dev>
References: <379750@nixpkgs.nixlore.dev> <379750.rc1944627449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379750#discussion_r1951945390
X-GitHub-Login: pinpox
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

I copied the description from the option above (which also is internal). I think it makes sense to keep them the same.
