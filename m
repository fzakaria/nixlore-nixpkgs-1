From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokapi: init at 1.9.6
Date: Sat, 15 Mar 2025 01:33:28 +0000
Message-ID: <372911.rc1996491719@nixpkgs.nixlore.dev>
In-Reply-To: <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev> <372911.patch.46666bba62ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911#discussion_r1996491719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gokapi.nix b/nixos/modules/services/networking/gokapi.nix
> @@ -0,0 +1,139 @@
> [...]
> +      type = lib.types.submodule {
> +        freeformType = settingsFormat.type;
> +        options = { };
> +      };
> +      default = { };
> +      description = ''
> +        Configuration settings for the generated config json file.
> +        See https://gokapi.readthedocs.io/en/latest/advanced.html#config-json for more information

```suggestion
        See <https://gokapi.readthedocs.io/en/latest/advanced.html#config-json> for more information
```
