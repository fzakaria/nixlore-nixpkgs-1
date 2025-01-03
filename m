From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloomeetunes: 2.10.9 -> 2.10.13
Date: Fri, 03 Jan 2025 01:31:34 +0000
Message-ID: <367729.rc1901408929@nixpkgs.nixlore.dev>
In-Reply-To: <367729.patch.197b44a0bdb1@nixpkgs.nixlore.dev>
References: <367729@nixpkgs.nixlore.dev> <367729.patch.197b44a0bdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367729#discussion_r1901408929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloomeetunes/update.sh b/pkgs/by-name/bl/bloomeetunes/update.sh
> @@ -0,0 +1,24 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl gnused jq yq nixVersions.latest bash coreutils common-updater-scripts

```suggestion
#!nix-shell -I nixpkgs=./. -i bash -p curl gnused jq yq nix bash coreutils common-updater-scripts
```
