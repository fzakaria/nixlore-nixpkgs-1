From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions: Add various C# extensions
Date: Sun, 28 Jul 2024 17:00:43 +0000
Message-ID: <329948.rc1694283641@nixpkgs.nixlore.dev>
In-Reply-To: <329948.patch.79b30f904c34@nixpkgs.nixlore.dev>
References: <329948@nixpkgs.nixlore.dev> <329948.patch.79b30f904c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329948#discussion_r1694283641
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1099,6 +1099,23 @@ let
> [...]
> +          version = "1.7.3";
> +          hash = "sha256-/ZLjnlLl6xmgEazdCbnuE6UuuV1tDwAjpxz+vmBuYHE=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/csharpier.csharpier-vscode/changelog";
> +          description = "CSharpier code formatter for Visual Studio Code";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=csharpier.csharpier-vscode";
> +          homePage = "https://github.com/belav/csharpier";

```suggestion
          homepage = "https://github.com/belav/csharpier";
```
