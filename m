From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.mkdocs-material-insiders: init at 9.5.36-insiders-4.53.13
Date: Sun, 22 Sep 2024 19:45:03 +0000
Message-ID: <343788.rc1770622551@nixpkgs.nixlore.dev>
In-Reply-To: <343788.patch.4d6a272c371a@nixpkgs.nixlore.dev>
References: <343788@nixpkgs.nixlore.dev> <343788.patch.4d6a272c371a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343788#discussion_r1770622551
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-material-insiders/default.nix b/pkgs/development/python-modules/mkdocs-material-insiders/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://github.com/squidfunk/mkdocs-material-insiders/blob/${version}/CHANGELOG";
> +    description = "Sponsor's edition of Material for MkDocs";
> +    downloadPage = "https://github.com/squidfunk/mkdocs-material-insiders";
> +    homepage = "https://squidfunk.github.io/mkdocs-material/insiders";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mahtaran ];
> +  };

```suggestion
  meta = {
    changelog = "https://github.com/squidfunk/mkdocs-material-insiders/blob/${version}/CHANGELOG";
    description = "Sponsor's edition of Material for MkDocs";
    downloadPage = "https://github.com/squidfunk/mkdocs-material-insiders";
    homepage = "https://squidfunk.github.io/mkdocs-material/insiders";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ mahtaran ];
  };
```
