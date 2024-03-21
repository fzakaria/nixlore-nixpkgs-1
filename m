From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.julialang.language-julia: init at 1.75.2
Date: Thu, 21 Mar 2024 23:36:34 +0000
Message-ID: <281264.rc1534852273@nixpkgs.nixlore.dev>
In-Reply-To: <281264.patch.d1e18faf3217@nixpkgs.nixlore.dev>
References: <281264@nixpkgs.nixlore.dev> <281264.patch.d1e18faf3217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281264#discussion_r1534852273
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2035,6 +2035,22 @@ let
> [...]
> +          name = "language-julia";
> +          publisher = "julialang";
> +          version = "1.75.2";
> +          sha256 = "sha256-wGguwyTy3jj89ud/nQw2vbtNxYuWkfi0qG6QGUyvuz4=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/julialang.language-julia/changelog";
> +          description = "Julia extension for Visual Studio Code";

```suggestion
          description = "A Visual Studio Code extension for Julia programming language";
```
