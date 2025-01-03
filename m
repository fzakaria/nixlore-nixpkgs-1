From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pilipalax: 1.0.22-beta.12+174 -> 1.1.0-beta.5
Date: Fri, 03 Jan 2025 01:27:13 +0000
Message-ID: <367631.rc1901407829@nixpkgs.nixlore.dev>
In-Reply-To: <367631.patch.d95d75e8e87c@nixpkgs.nixlore.dev>
References: <367631@nixpkgs.nixlore.dev> <367631.patch.d95d75e8e87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367631#discussion_r1901407829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pilipalax/update.sh b/pkgs/by-name/pi/pilipalax/update.sh
> @@ -0,0 +1,24 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq yq nixVersions.latest bash coreutils common-updater-scripts

```suggestion
#!nix-shell -I nixpkgs=./. -i bash -p curl jq yq nix bash coreutils common-updater-scripts
```
