From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 26 Sep 2024 21:57:38 +0000
Message-ID: <344300.rc1777774953@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1777774953
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,276 @@
> [...]
> +`upload/upload/`. In order to replace just the prefix, and not all
> +occurrences of `upload` the left-hand-side also captures the path
> +segment after `upload/`.
> +
> +### Prepare new database and library {#module-immich-migrating-from-docker-compose-prepare-db}
> +
> +To ensure that the new database does not contain any residual data
> +from the brief time Immich was started on the system, we are going to

```suggestion
from the brief time Immich was initially started on the system, we are going to
```
