From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 24 Sep 2024 22:07:29 +0000
Message-ID: <344300.rc1774147703@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1774147703
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,265 @@
> [...]
> +```console
> +# docker exec immich_postgres pg_dump --username immich immich -f /tmp/immich.sql
> +# docker cp immich_postgres:/tmp/immich.sql ./immich.sql
> +```
> +
> +::: {.note}
> +While `pg_dump` offers a few output formats, this guide relies on it
> +being `plain` (default), as we will have to modify it later.

```suggestion
being `plain` (default), as it will be modified in later steps.
```
