From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 1.2.2 -> 1.3.1
Date: Thu, 03 Jul 2025 12:09:00 +0000
Message-ID: <422065.rc2182623290@nixpkgs.nixlore.dev>
In-Reply-To: <422065.patch.4433aa4f3fdb@nixpkgs.nixlore.dev>
References: <422065@nixpkgs.nixlore.dev> <422065.patch.4433aa4f3fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422065#discussion_r2182623290
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb/update.sh b/pkgs/by-name/du/duckdb/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p cacert jq git moreutils nix nix-prefetch-github
> +#!nix-shell -i bash -p cacert jq git moreutils nix nix-prefetch-github gh

I noticed that the script calls `gh` but it is not defined as a dependency (I didn't had it on my machine)
