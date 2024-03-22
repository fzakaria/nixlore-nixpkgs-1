From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_5: add update script
Date: Fri, 22 Mar 2024 17:48:39 +0000
Message-ID: <287047.rc1535974649@nixpkgs.nixlore.dev>
In-Reply-To: <287047.rc1535934556@nixpkgs.nixlore.dev>
References: <287047@nixpkgs.nixlore.dev> <287047.rc1535934556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287047#discussion_r1535974649
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5/update.sh b/pkgs/servers/etcd/3.5/update.sh
> @@ -0,0 +1,68 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnugrep gnused jq nix-prefetch
> +
> +set -x -eu -o pipefail
> +
> +ETCD_VERSION_MAJOR_MINOR=3.5

Great idea. Thanks.
