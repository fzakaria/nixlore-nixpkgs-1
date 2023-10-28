From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sqlite-migrate: init at version 0.1a2
Date: Sat, 28 Oct 2023 04:36:05 +0000
Message-ID: <263355.rc1375164465@nixpkgs.nixlore.dev>
In-Reply-To: <263355.patch.b19edaec41ea@nixpkgs.nixlore.dev>
References: <263355@nixpkgs.nixlore.dev> <263355.patch.b19edaec41ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263355#discussion_r1375164465
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-migrate/default.nix b/pkgs/development/python-modules/sqlite-migrate/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "sqlite_migrate"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple database migration system for SQLite, based on sqlite-utils";
> +    homepage = "https://github.com/simonw/sqlite-migrate";

```suggestion
    homepage = "https://github.com/simonw/sqlite-migrate";
    changelog = "https://github.com/simonw/sqlite-migrate/releases/tag/${version}"
```
Adding changelog is useful for future updates.
