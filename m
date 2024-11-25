From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searxng: 0-unstable-2024-11-17 -> 0-unstable-2024-11-25; python312Packages.fasttext-predict: 0.9.2.2 -> 0.9.2.4
Date: Mon, 25 Nov 2024 14:53:34 +0000
Message-ID: <359002.rc1856756794@nixpkgs.nixlore.dev>
In-Reply-To: <359002.patch.222e2c86bd6e@nixpkgs.nixlore.dev>
References: <359002@nixpkgs.nixlore.dev> <359002.patch.222e2c86bd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359002#discussion_r1856756794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
> @@ -8,17 +8,17 @@
> [...]
> +      rev = "bad070b4bc2c5afa73edea546c68d3e142a476fc";
> +      hash = "sha256-pJl0pD+lx1L7CMKEZaK15ahd96gwWKsR53EVF7RRNtY=";
>      };
>  
>      postPatch = ''
> -      sed -i 's/==.*$//' requirements.txt
> +      sed -i 's/==/>=/' requirements.txt
>      '';

This is somehow not written into the wheel and hence not validated but it should ...
