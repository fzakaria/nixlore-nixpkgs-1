From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lessc: repackage with buildNpmPackage
Date: Fri, 22 Nov 2024 13:31:05 +0000
Message-ID: <323705.rc1853919136@nixpkgs.nixlore.dev>
In-Reply-To: <323705.patch.ffb0c35cb985@nixpkgs.nixlore.dev>
References: <323705@nixpkgs.nixlore.dev> <323705.patch.ffb0c35cb985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323705#discussion_r1853919136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lessc/plugins/clean-css/update.sh b/pkgs/by-name/le/lessc/plugins/clean-css/update.sh
> @@ -0,0 +1,31 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts nodejs prefetch-npm-deps sd

```suggestion
#!nix-shell -i bash -p curl gnused jq common-updater-scripts nodejs prefetch-npm-deps
```
