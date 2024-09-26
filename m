From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 26 Sep 2024 21:58:01 +0000
Message-ID: <344300.rc1777775193@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1777775193
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,276 @@
> [...]
> +### Prepare new database and library {#module-immich-migrating-from-docker-compose-prepare-db}
> +
> +To ensure that the new database does not contain any residual data
> +from the brief time Immich was started on the system, we are going to
> +drop all existing data. To do so, first start an interactive `psql`
> +session as the Postgres superuser in the `immich` database. The
> +superuser is needed to create some of the extensions later. The
> +`immich` user will not be able to do that even in its own database.

```suggestion
superuser is needed to create some of the extensions later; the
`immich` user will not be able to do that even in its own database.
```
