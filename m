From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Fri, 28 Mar 2025 15:47:57 +0000
Message-ID: <391329.rc2018919451@nixpkgs.nixlore.dev>
In-Reply-To: <391329.rc2005203267@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev> <391329.rc2005203267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#discussion_r2018919451
X-GitHub-Login: Ma27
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

I don't see tbh how a description being too long could break the layout of s.n.o.

Anyways, I've written long description blocks as well and they look OK: https://search.nixos.org/options?channel=unstable&show=services.postgresql.systemCallFilter&from=0&size=50&sort=relevance&type=packages&query=systemCallF

Also, if this would be the case, the answer would be to fix s.n.o. and not to discourage people from actually writing useful documentation ;-)
