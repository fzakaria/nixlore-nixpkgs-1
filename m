From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvswitch: 3.1.1 -> 3.2.1, openvswitch-lts: 2.17.6 -> 2.17.8
Date: Fri, 15 Dec 2023 01:57:16 +0000
Message-ID: <274126.rc1427472334@nixpkgs.nixlore.dev>
In-Reply-To: <274126.rc1427452900@nixpkgs.nixlore.dev>
References: <274126@nixpkgs.nixlore.dev> <274126.rc1427452900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274126#discussion_r1427472334
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openvswitch/update.sh b/pkgs/os-specific/linux/openvswitch/update.sh
> @@ -0,0 +1,23 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i nu -p common-updater-scripts

Oops, I had nushell in originally as the interpreter, but that's a command not a package and I never added it to the package list. Fixed.
