From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Thu, 24 Apr 2025 20:36:05 +0000
Message-ID: <401497.rc2059189913@nixpkgs.nixlore.dev>
In-Reply-To: <401497.patch.ac8c86c51e1d@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev> <401497.patch.ac8c86c51e1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#discussion_r2059189913
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -72,7 +72,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      defaultCargoTestFlags="$cargoTestFlags"
>  
> -    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files"
> +    cargoTestFlags="$defaultCargoTestFlags --package cosmic-files -- \

TODO: Need to document why we're skipping some tests.
