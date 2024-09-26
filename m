From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 26 Sep 2024 16:16:44 +0000
Message-ID: <344300.rc1777397970@nixpkgs.nixlore.dev>
In-Reply-To: <344300.rc1776620024@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.rc1776620024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1777397970
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,277 @@
> [...]
> +advisable in case something goes wrong.
> +
> +Example, assuming your Immich database is running in a container
> +named `immich_postgres`:
> +
> +```console
> +# docker exec immich_postgres pg_dump --username immich immich -f /tmp/immich.sql
> +# docker cp immich_postgres:/tmp/immich.sql /var/backup/immich.sql

I have changed it to your proposal, but added a warning about `-t` too.
