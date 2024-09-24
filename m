From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 24 Sep 2024 22:09:01 +0000
Message-ID: <344300.rc1774148900@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1774148900
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,265 @@
> [...]
> ++SELECT pg_catalog.set_config('search_path', 'public', false);
> + SET check_function_bodies = false;
> + SET xmloption = content;
> + SET client_min_messages = warning;
> +```
> +
> +The next issue we will need to work around is that Immich' Docker
> +deployment caused all your image files to be referenced relative to

```suggestion
deployment caused all library files to be referenced relative to
```
