From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 26 Sep 2024 08:52:27 +0000
Message-ID: <344300.rc1776657161@nixpkgs.nixlore.dev>
In-Reply-To: <344300.rc1776643601@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.rc1776643601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1776657161
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,277 @@
> [...]
> +
> +To ensure that the new database does not contain any residual data
> +from the brief time Immich was started on the system, we are going to
> +drop all existing data. To do so, first start an interactive `psql`
> +session as the Postgres superuser in the `immich` database:
> +
> +```console
> +# sudo -u postgres psql immich

I *think* some of the extensions couldn't be created when I tried as `immich`.
