From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mkdocs-material-insiders: init at 9.5.36-insiders-4.53.13
Date: Sun, 22 Sep 2024 19:44:35 +0000
Message-ID: <343788.rc1770622433@nixpkgs.nixlore.dev>
In-Reply-To: <343788.patch.4e2056d7c98c@nixpkgs.nixlore.dev>
References: <343788@nixpkgs.nixlore.dev> <343788.patch.4e2056d7c98c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343788#discussion_r1770622433
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-git-committers-plugin-2/default.nix b/pkgs/development/python-modules/mkdocs-git-committers-plugin-2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "MkDocs plugin for displaying a list of contributors on each page";
> +    homepage = "https://github.com/ojacques/mkdocs-git-committers-plugin-2";
> +    changelog = "https://github.com/ojacques/mkdocs-git-committers-plugin-2/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mahtaran ];
> +  };

```suggestion
  meta = {
    description = "MkDocs plugin for displaying a list of contributors on each page";
    homepage = "https://github.com/ojacques/mkdocs-git-committers-plugin-2";
    changelog = "https://github.com/ojacques/mkdocs-git-committers-plugin-2/releases/tag/${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ mahtaran ];
  };
```
