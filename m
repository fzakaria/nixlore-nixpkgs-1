From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions: Add various C# extensions
Date: Sun, 28 Jul 2024 14:52:12 +0000
Message-ID: <329948.rc1694263149@nixpkgs.nixlore.dev>
In-Reply-To: <329948.patch.79b30f904c34@nixpkgs.nixlore.dev>
References: <329948@nixpkgs.nixlore.dev> <329948.patch.79b30f904c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329948#discussion_r1694263149
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1099,6 +1099,18 @@ let
> [...]
> +      csharpier.csharpier-vscode = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "csharpier-vscode";
> +          publisher = "csharpier";
> +          version = "1.7.3";
> +          hash = "sha256-/ZLjnlLl6xmgEazdCbnuE6UuuV1tDwAjpxz+vmBuYHE=";
> +        };
> +        meta = {

Meta is incomplete. Add changelog, downloadPage, description, homepage, maintainers, etc.
Consider making yourself a maintainer to be notified on updates.
