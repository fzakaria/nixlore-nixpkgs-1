From: "robinheghan" <robinheghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gren: 0.4.5 -> 0.6.1
Date: Thu, 14 Aug 2025 07:30:08 +0000
Message-ID: <401729.rc2275730892@nixpkgs.nixlore.dev>
In-Reply-To: <401729.rc2274574581@nixpkgs.nixlore.dev>
References: <401729@nixpkgs.nixlore.dev> <401729.rc2274574581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401729#discussion_r2275730892
X-GitHub-Login: robinheghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gren/update.sh b/pkgs/by-name/gr/gren/update.sh
> @@ -1,22 +1,24 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p cabal2nix curl jq
> +#!nix-shell -i bash -p cabal2nix curl jq nixfmt-rfc-style

Do you want me to create a new PR removing the line?
