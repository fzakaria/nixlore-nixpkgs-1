From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyguard: 1.7.1 -> 1.7.2
Date: Fri, 03 Jan 2025 04:17:40 +0000
Message-ID: <367752.rc1901454767@nixpkgs.nixlore.dev>
In-Reply-To: <367752.patch.678fae38c730@nixpkgs.nixlore.dev>
References: <367752@nixpkgs.nixlore.dev> <367752.patch.678fae38c730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367752#discussion_r1901454767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh
> @@ -0,0 +1,28 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p bash nixVersions.latest curl coreutils jq common-updater-scripts

Why do we need nix latest here?
