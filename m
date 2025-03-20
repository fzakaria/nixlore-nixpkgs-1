From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Thu, 20 Mar 2025 09:48:29 +0000
Message-ID: <391329.rc2005196201@nixpkgs.nixlore.dev>
In-Reply-To: <391329.patch.601a6a6082a1@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev> <391329.patch.601a6a6082a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#discussion_r2005196201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysfs.nix b/nixos/modules/config/sysfs.nix
> @@ -0,0 +1,192 @@
> +{
> +  lib,
> +  config,
> +  ...
> +}:
> +
> +let
> +  inherit (builtins)

All those can be directly taken from lib. Also the lib variants sometimes have fallbacks for older nix versions.
