From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Sat, 01 Jun 2024 01:48:25 +0000
Message-ID: <270372.rc1623088131@nixpkgs.nixlore.dev>
In-Reply-To: <270372.r2091918937@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.r2091918937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1623088131
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/update.bash b/pkgs/by-name/ne/nexus-mods-app/update.bash
> @@ -0,0 +1,19 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts

```suggestion
#!nix-shell -I nixpkgs=./. -i bash -p nix-update
```
