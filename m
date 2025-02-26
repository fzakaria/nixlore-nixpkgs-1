From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Wed, 26 Feb 2025 23:39:35 +0000
Message-ID: <385409.rc1972584809@nixpkgs.nixlore.dev>
In-Reply-To: <385409.rc1972581223@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev> <385409.rc1972581223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#discussion_r1972584809
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/update.sh b/pkgs/by-name/ya/yazi-unwrapped/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts nix-prefetch
> +#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts gawk nix

You're right, I don't think we do.
