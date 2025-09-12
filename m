From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Fri, 12 Sep 2025 08:21:07 +0000
Message-ID: <407091.rc2343399894@nixpkgs.nixlore.dev>
In-Reply-To: <407091.patch.dec5f03ecc62@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev> <407091.patch.dec5f03ecc62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#discussion_r2343399894
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/althttpd/update.sh b/pkgs/by-name/al/althttpd/update.sh
> @@ -0,0 +1,34 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p common-updater-scripts jq

might want `gawk` in here for that `awk` usage
