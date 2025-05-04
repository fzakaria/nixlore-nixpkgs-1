From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jai: init at 0.2.010
Date: Sun, 04 May 2025 08:02:51 +0000
Message-ID: <403469.rc2072549490@nixpkgs.nixlore.dev>
In-Reply-To: <403469.patch.5c28ddb1e5db@nixpkgs.nixlore.dev>
References: <403469@nixpkgs.nixlore.dev> <403469.patch.5c28ddb1e5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403469#discussion_r2072549490
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai/package.nix b/pkgs/by-name/ja/jai/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      name = zipName;
> +      sha256 = "sha256-7S0DFvmiKEvmCT12ukwLu+SSitk4y6BuS6WWCImeOhc=";
> +    };
> +    nativeBuildInputs = [ unzip ];
> +    buildCommand = "unzip $src -d $out";
> +  };
> +  meta = {
> +    description = "Powerful language to write efficient reliable software in simple ways";

Words like "powerful", "reliable", and "simple" are marketing, not part of a useful description. Is the language functional, imperative, OO, other? What sort of type system does it have? Is it designed for a specific purpose (game dev, web dev, etc)? That sort of thing would be useful.
