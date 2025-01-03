From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butterfly: 2.2.2 -> 2.2.3
Date: Fri, 03 Jan 2025 01:23:20 +0000
Message-ID: <367867.rc1901406607@nixpkgs.nixlore.dev>
In-Reply-To: <367867.patch.13beb4934686@nixpkgs.nixlore.dev>
References: <367867@nixpkgs.nixlore.dev> <367867.patch.13beb4934686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367867#discussion_r1901406607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butterfly/update.sh b/pkgs/by-name/bu/butterfly/update.sh
> @@ -0,0 +1,20 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq yq nixVersions.latest bash coreutils nix-update

```suggestion
#!nix-shell -I nixpkgs=./. -i bash -p curl jq yq nix bash coreutils nix-update
```
