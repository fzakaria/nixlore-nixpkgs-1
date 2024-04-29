From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.flake8: init at 2023.6.0
Date: Mon, 29 Apr 2024 20:57:28 +0000
Message-ID: <307449.rc1583755191@nixpkgs.nixlore.dev>
In-Reply-To: <307449.rc1583750388@nixpkgs.nixlore.dev>
References: <307449@nixpkgs.nixlore.dev> <307449.rc1583750388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307449#discussion_r1583755191
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2851,6 +2851,22 @@ let
> [...]
> +      ms-python.flake8 = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "flake8";
> +          publisher = "ms-python";
> +          version = "2023.6.0";
> +          hash = "sha256-Hk7rioPvrxV0zMbwdighBAlGZ43rN4DLztTyiHqO6o4";
> +        };
> +        meta = with lib; {

Consider reading the conventions for VSCode extensions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/README.md

Relevant points:
- changelog
- description
- [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nixfmt-rfc-style)
