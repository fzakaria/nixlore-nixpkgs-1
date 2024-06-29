From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Sat, 29 Jun 2024 16:24:58 +0000
Message-ID: <322512.rc1659890711@nixpkgs.nixlore.dev>
In-Reply-To: <322512.patch.b33ac05d043c@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev> <322512.patch.b33ac05d043c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#discussion_r1659890711
X-GitHub-Login: 0x4A6F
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

```diff
-repo=https://github.com/nixos/nixpkgs
+repo=https://github.com/NixOS/nixpkgs
```
