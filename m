From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ne: modernize
Date: Sun, 01 Jun 2025 02:14:03 +0000
Message-ID: <412500.rc2118573296@nixpkgs.nixlore.dev>
In-Reply-To: <412500.rc2118303284@nixpkgs.nixlore.dev>
References: <412500@nixpkgs.nixlore.dev> <412500.rc2118303284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412500#discussion_r2118573296
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/ne/package.nix b/pkgs/by-name/ne/ne/package.nix
> @@ -9,22 +9,24 @@
> [...]
> -    sha256 = "sha256-n8PERQD9G4jmW4avQjbFofrSapyRoSbQ2k1LzVt0i1o=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-n8PERQD9G4jmW4avQjbFofrSapyRoSbQ2k1LzVt0i1o=";
>    };
>  
>    postPatch = ''
>      substituteInPlace makefile --replace "./version.pl" "perl version.pl"
>      substituteInPlace src/makefile --replace "-lcurses" "-lncurses"

Nice catch. thanks.
