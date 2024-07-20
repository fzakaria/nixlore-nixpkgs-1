From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions: add ms-python.flake8 and ms-python.pylint, update ms-python.black-formatter
Date: Sat, 20 Jul 2024 12:11:02 +0000
Message-ID: <328632.rc1685414788@nixpkgs.nixlore.dev>
In-Reply-To: <328632.patch.2a8375b956a0@nixpkgs.nixlore.dev>
References: <328632@nixpkgs.nixlore.dev> <328632.patch.2a8375b956a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328632#discussion_r1685414788
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3190,6 +3190,21 @@ let
> [...]
> +      ms-python.flake8 = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "flake8";
> +          publisher = "ms-python";
> +          version = "2023.10.0";
> +          hash = "sha256-4Vjw8yJPrxLg0hcoTw8AEBEcmQ9sEUNqFaHLxICks0E=";
> +        };
> +        meta = with lib; {

```suggestion
        meta = {
```
- Please, don't introduce nested with.
  https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vscode/extensions#conventions-for-adding-new-extensions

- Changelog is missing.

- Consider adding yourself as maintainer.
