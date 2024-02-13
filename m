From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer{,-bin}: fix update{,-bin}.sh script
Date: Tue, 13 Feb 2024 18:43:03 +0000
Message-ID: <288287.rc1488407906@nixpkgs.nixlore.dev>
In-Reply-To: <288287.rc1488347958@nixpkgs.nixlore.dev>
References: <288287@nixpkgs.nixlore.dev> <288287.rc1488347958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288287#discussion_r1488407906
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/update.sh b/pkgs/games/osu-lazer/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=../../../. -i bash -p curl jq common-updater-scripts

`maintainers/scripts/update.nix` script assumes it is run in the root of the `nixpkgs` repo.
