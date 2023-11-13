From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/postgresql: document psql 15 changes
Date: Mon, 13 Nov 2023 15:41:30 +0000
Message-ID: <267238.rc1391289747@nixpkgs.nixlore.dev>
In-Reply-To: <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
References: <267238@nixpkgs.nixlore.dev> <267238.patch.84355b18b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267238#discussion_r1391289747
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -39,6 +39,77 @@ By default, PostgreSQL stores its databases in {file}`/var/lib/postgresql/$psqlS
> [...]
> +### Assigning extra permissions
> +
> +For many cases, it will be enough to have the database user be the
> +owner. Until `services.postgresql.ensureUsers.*.ensurePermissions` has
> +been re-thought, if more users need access to the database, please use
> +one of the following approaches:
> +
> +**WARNING:** please steer clear of `services.postgresql.initialScript`

```suggestion
**WARNING:** `services.postgresql.initialScript` is not recommended for `ensurePermissions` replacement as …
```
