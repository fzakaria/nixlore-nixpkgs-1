From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.danielgavin.ols: init 0.1.28
Date: Fri, 31 May 2024 18:20:02 +0000
Message-ID: <316165.rc1622799517@nixpkgs.nixlore.dev>
In-Reply-To: <316165.patch.d3e8bd6cae48@nixpkgs.nixlore.dev>
References: <316165@nixpkgs.nixlore.dev> <316165.patch.d3e8bd6cae48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316165#discussion_r1622799517
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1030,6 +1030,22 @@ let
>          };
>        };
>  
> +      danielgavin.ols = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          publisher = "danielgavin";
> +          name = "ols";
> +          version = "0.1.26";

```suggestion
          version = "0.1.28";
```
https://marketplace.visualstudio.com/items?itemName=DanielGavin.ols
