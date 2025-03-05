From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.illixion.vscode-vibrancy-continued: init at 1.1.44
Date: Wed, 05 Mar 2025 12:24:29 +0000
Message-ID: <386350.rc1981303262@nixpkgs.nixlore.dev>
In-Reply-To: <386350.patch.bbc524b3b184@nixpkgs.nixlore.dev>
References: <386350@nixpkgs.nixlore.dev> <386350.patch.bbc524b3b184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386350#discussion_r1981303262
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -809,6 +809,23 @@ let
> [...]
>        };
>  
> +      illixion.vscode-vibrancy-continued = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscode-vibrancy-continued";
> +          publisher = "illixion";
> +          version = "1.1.44";
> +          sha256 = "sha256-1oEfnS7BBKPJ9cSu05S6GQsN76nk5JW7aBq/2O8raSY=";

```suggestion
          hash = "sha256-1oEfnS7BBKPJ9cSu05S6GQsN76nk5JW7aBq/2O8raSY=";
```
