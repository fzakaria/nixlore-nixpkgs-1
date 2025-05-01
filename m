From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Thu, 01 May 2025 20:00:25 +0000
Message-ID: <309327.rc2070731831@nixpkgs.nixlore.dev>
In-Reply-To: <309327.r2810598652@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.r2810598652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2070731831
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/update.sh b/pkgs/by-name/ol/olympus/update.sh
> @@ -0,0 +1,32 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts
> +
> +set -eu -o pipefail
> +
> +attr=olympus.passthru.unwrapped

```suggestion
attr=olympus-unwrapped
```
Also, move `update.sh` to `pkgs/by-name/ol/olympus-unwrapped`.
