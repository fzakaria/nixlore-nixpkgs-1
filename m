From: "d4ilyrun" <d4ilyrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: added passthru.updateScript
Date: Thu, 11 Jul 2024 16:29:55 +0000
Message-ID: <325352.rc1674326539@nixpkgs.nixlore.dev>
In-Reply-To: <325352.rc1669374626@nixpkgs.nixlore.dev>
References: <325352@nixpkgs.nixlore.dev> <325352.rc1669374626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325352#discussion_r1674326539
X-GitHub-Login: d4ilyrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/update.sh b/pkgs/by-name/mi/miru/update.sh
> @@ -0,0 +1,52 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq gnused
> +
> +set -euo pipefail
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +if [[ ! "$(basename $ROOT)" == "miru" || ! -f "$ROOT/package.nix" ]]; then
> +    echo "ERROR: Not in the miru folder"

@matteo-pacini You re-requested a review but did not fix this last issue, was this a mistake?
