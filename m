From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kazumi: 1.4.7 -> 1.4.8
Date: Fri, 03 Jan 2025 04:17:27 +0000
Message-ID: <368443.rc1901454732@nixpkgs.nixlore.dev>
In-Reply-To: <368443.patch.3dfa9a5456a3@nixpkgs.nixlore.dev>
References: <368443@nixpkgs.nixlore.dev> <368443.patch.3dfa9a5456a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368443#discussion_r1901454732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazumi/update.sh b/pkgs/by-name/ka/kazumi/update.sh
> @@ -0,0 +1,19 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p curl jq yq nixVersions.latest bash coreutils nix-update

Why do we need nix latest here?
