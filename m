From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 26 Sep 2024 21:55:50 +0000
Message-ID: <344300.rc1777773549@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1777773549
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,276 @@
> [...]
> +
> +```console
> +# docker exec immich_postgres pg_dump --username immich immich -f /tmp/immich.sql > /var/backup/immich.sql
> +```
> +
> +::: {.warning}
> +Do not add `-t`/`--tty` to the `docker` command when using it in a
> +pipe. Using this option will combine STDOUT and STDERR as well as

```suggestion
pipe. Using this option will combine STDOUT and STDERR, as well as
```
