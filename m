From: "astrobeastie" <astrobeastie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spot-automata: init at 2.16.2
Date: Wed, 25 Jun 2025 08:44:01 +0000
Message-ID: <419673.rc2166163931@nixpkgs.nixlore.dev>
In-Reply-To: <419673.rc2165820137@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev> <419673.rc2165820137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673#discussion_r2166163931
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spot-tools/package.nix b/pkgs/by-name/sp/spot-tools/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "2.13.2";
> +
> +  src = fetchurl {
> +    url = "https://www.lrde.epita.fr/dload/spot/spot-${version}.tar.gz";
> +    hash = "sha256-pBKzu675UCFaL3GHDuJPAdciM4tlfK2YOfOaz/GEEBE=";
> +  };
> +
> +  buildInputs = [ python3 ];

Hm strange, it seems to build fine, but then again python is only needed for some parts. maybe I need to figure out how to test that.
