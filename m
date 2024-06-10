From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbgate: 5.2.8 -> 5.3.0
Date: Mon, 10 Jun 2024 13:39:37 +0000
Message-ID: <318546.rc1633271531@nixpkgs.nixlore.dev>
In-Reply-To: <318546.patch.f072f14c4791@nixpkgs.nixlore.dev>
References: <318546@nixpkgs.nixlore.dev> <318546.patch.f072f14c4791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318546#discussion_r1633271531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbgate/package.nix b/pkgs/by-name/db/dbgate/package.nix
> @@ -7,39 +7,37 @@
> [...]
> -  meta = with lib; {
> -    description = "Database manager for MySQL, PostgreSQL, SQL Server, MongoDB, SQLite and others";
> -    homepage = "https://github.com/dbgate/dbgate";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ luftmensch-luftmensch ];
> -    changelog = "https://github.com/dbgate/dbgate/blob/master/CHANGELOG.md";
> +  meta = {
> +    description = "Database manager for MySQL, PostgreSQL, SQL Server, MongoDB, SQLite and others.";

```suggestion
    description = "Database manager for MySQL, PostgreSQL, SQL Server, MongoDB, SQLite and others";
```
we recently merged a treewide PR to fix those 😅
