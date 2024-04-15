From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Mon, 15 Apr 2024 13:42:31 +0000
Message-ID: <297434.rc1565822645@nixpkgs.nixlore.dev>
In-Reply-To: <297434.patch.0849e0fe7a9c@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.patch.0849e0fe7a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1565822645
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -0,0 +1,146 @@
> [...]
> +      settings = mkOption {
> +        type = with lib.types; attrsOf (oneOf [ str int bool ]);
> +        default = { };
> +        example = {
> +          load = false;
> +          save = false;
> +        };
> +        description = lib.mdDoc ''

```suggestion
        description = ''
```
