From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.flake8: init at 2023.6.0
Date: Thu, 02 May 2024 13:18:36 +0000
Message-ID: <307449.rc1587623211@nixpkgs.nixlore.dev>
In-Reply-To: <307449.rc1586921686@nixpkgs.nixlore.dev>
References: <307449@nixpkgs.nixlore.dev> <307449.rc1586921686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307449#discussion_r1587623211
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2851,6 +2851,22 @@ let
>          };
>        };
>  
> +      ms-python.flake8 = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "flake8";
> +          publisher = "ms-python";
> +          version = "2023.6.0";

https://github.com/microsoft/vscode-flake8/releases/tag/v2023.10.0
