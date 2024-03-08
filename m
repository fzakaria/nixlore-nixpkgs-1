From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kminion: init at 2.2.6
Date: Fri, 08 Mar 2024 05:54:44 +0000
Message-ID: <293189.rc1517196194@nixpkgs.nixlore.dev>
In-Reply-To: <293189.rc1516823313@nixpkgs.nixlore.dev>
References: <293189@nixpkgs.nixlore.dev> <293189.rc1516823313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293189#discussion_r1517196194
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kminion/update.sh b/pkgs/by-name/km/kminion/update.sh
> @@ -0,0 +1,4 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq nix-update common-updater-scripts

The dangers of copy-paste, nice catch :p
