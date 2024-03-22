From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jackmacwindows.craftos-pc: init at 1.2.2
Date: Fri, 22 Mar 2024 09:46:46 +0000
Message-ID: <285654.rc1535316807@nixpkgs.nixlore.dev>
In-Reply-To: <285654.patch.ee181285b1ed@nixpkgs.nixlore.dev>
References: <285654@nixpkgs.nixlore.dev> <285654.patch.ee181285b1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285654#discussion_r1535316807
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1991,6 +1992,39 @@ let
> [...]
> +          description = "A Visual Studio Code extension for opening a CraftOS-PC window";
> +          homepage = "https://www.craftos-pc.cc/docs/extension";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=jackmacwindows.craftos-pc";
> +          changelog = "https://marketplace.visualstudio.com/items/jackmacwindows.craftos-pc/changelog";
> +          license = licenses.mit;
> +          maintainers = with maintainers; [ tomodachi94 ];
> +          platforms = craftos-pc.meta.platforms;
> +        };

```suggestion
        meta = {
          changelog = "https://marketplace.visualstudio.com/items/jackmacwindows.craftos-pc/changelog";
          description = "A Visual Studio Code extension for opening a CraftOS-PC window";
          downloadPage = "https://marketplace.visualstudio.com/items?itemName=jackmacwindows.craftos-pc";
          homepage = "https://www.craftos-pc.cc/docs/extension";
          license = lib.licenses.mit;
          maintainers = with lib.maintainers; [ tomodachi94 ];
          platforms = craftos-pc.meta.platforms;
        };
```
