From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: init at 17.1.6
Date: Sun, 27 Oct 2024 15:34:24 +0000
Message-ID: <344796.rc1818125668@nixpkgs.nixlore.dev>
In-Reply-To: <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
References: <344796@nixpkgs.nixlore.dev> <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344796#discussion_r1818125668
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +        "https://www.navicat.com/products/navicat-premium-lite"
> +      else
> +        "https://www.navicat.com/products/navicat-premium";
> +    description =
> +      if isLite then
> +        "Navicat Premium Lite is a compact version of Navicat, packed with the core features needed for users who primarily need to perform basic database operations"
> +      else
> +        "Navicat Premium is a database development tool that allows you to simultaneously connect to MySQL, PostgreSQL, MongoDB, MariaDB, SQL Server, Oracle, SQLite, and Redis databases from a single application";

```suggestion
    description = "Database development tool that allows you to simultaneously connect to many databases";
```
