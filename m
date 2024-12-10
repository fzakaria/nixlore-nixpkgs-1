From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Tue, 10 Dec 2024 15:15:56 +0000
Message-ID: <363626.rc1878292751@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.be677db1b394@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.be677db1b394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1878292751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/update.sh b/pkgs/by-name/mu/multipass/update.sh
> @@ -0,0 +1,86 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix-prefetch-github yj git
> +# shellcheck shell=bash
> +
> +set -euo pipefail
> +
> +multipass_dir="./pkgs/by-name/mu/multipass"

We should abduct this from $0
