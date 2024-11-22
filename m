From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 11:30:59 +0000
Message-ID: <357946.rc1853770930@nixpkgs.nixlore.dev>
In-Reply-To: <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853770930
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase/update.sh b/pkgs/by-name/ph/phase/update.sh
> @@ -0,0 +1,42 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq nix-prefetch common-updater-scripts nix coreutils
> +# shellcheck shell=bash
> +set - euo pipefail
> +
> +  # Fetch the latest Phase CLI version from GitHub https://github.com/phasehq/cli
> +  REPO="phasehq/cli"

```suggestion
# shellcheck shell=bash
set -euo pipefail

# Fetch the latest Phase CLI version from GitHub https://github.com/phasehq/cli
REPO="phasehq/cli"
```
