From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Sat, 29 Jun 2024 20:00:27 +0000
Message-ID: <322512.rc1659969688@nixpkgs.nixlore.dev>
In-Reply-To: <322512.rc1659890711@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.rc1659890711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1659969688
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/update-pinned-nixpkgs.sh b/ci/update-pinned-nixpkgs.sh
> @@ -0,0 +1,16 @@
> [...]
> +#!nix-shell -i bash -p jq
> +
> +set -euo pipefail
> +
> +# https://stackoverflow.com/a/246128
> +SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
> +
> +repo=https://github.com/nixos/nixpkgs

GitHub also works with the lowercase version, so I don't think this matters nor worth changing, even if only to set a precedent for less bikeshedding :P
