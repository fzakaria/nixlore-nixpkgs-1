From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Thu, 20 Mar 2025 09:51:11 +0000
Message-ID: <391329.rc2005203267@nixpkgs.nixlore.dev>
In-Reply-To: <391329.patch.601a6a6082a1@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev> <391329.patch.601a6a6082a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#discussion_r2005203267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysfs.nix b/nixos/modules/config/sysfs.nix
> @@ -0,0 +1,192 @@
> [...]
> +    boot.kernel.sysfs = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = lib.types.attrsOf sysfsAttrs // {
> +          description = "nested attribute set of null or sysfs attribute values";
> +        };
> +      };
> +
> +      description = ''

I am not sure if that will display properly on search.nxios.org because of its length.
