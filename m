From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 10:03:04 +0000
Message-ID: <296581.rc1527462560@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527462013@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527462013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527462560
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix b/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
> @@ -0,0 +1,93 @@
> [...]
> +    #    --replace '-o ''${LIBOWN}' "" \
> +    #    --replace '-g ''${LIBGRP}' "" \
> +    #    --replace '-o ''${MANOWN}' "" \
> +    #    --replace '-g ''${MANGRP}' "" \
> +    #    --replace '-o ''${NLSOWN}' "" \
> +    #    --replace '-g ''${NLSGRP}' ""
> +    #done
> +    #set -e

It is dead! I kept it around because I wasn't sure if it was right and then forgot about it until it was mass rebuild time :( I will eat that rebuild now
