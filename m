From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 24 Sep 2024 22:03:51 +0000
Message-ID: <344300.rc1774145116@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1774145116
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,265 @@
> [...]
> +values.
> +
> +### Assumptions {#module-immich-migrating-from-docker-compose-assumptions}
> +
> +For the sake of this guide, we are going to assume a few things:
> +
> +1. Your current installation's database name and username is `immich`
> +2. Your NixOS installation's database name and username is going to

```suggestion
2. Your NixOS installation's database name and username are going to
```
