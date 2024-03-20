From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Wed, 20 Mar 2024 21:52:29 +0000
Message-ID: <291443.rc1532926318@nixpkgs.nixlore.dev>
In-Reply-To: <291443.rc1529392194@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev> <291443.rc1529392194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#discussion_r1532926318
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/update.sh b/pkgs/by-name/pl/plasticity/update.sh
> @@ -0,0 +1,17 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts
> +#shellcheck shell=bash
> +
> +set -eu -o pipefail
> +
> +version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \

my bad, I ran nix-update which by default doesn't use `updateScript` ( lesson learned )
