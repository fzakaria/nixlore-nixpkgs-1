From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.5.0 -> 5.0
Date: Sun, 24 Mar 2024 13:59:07 +0000
Message-ID: <284378.rc1536823017@nixpkgs.nixlore.dev>
In-Reply-To: <284378.rc1485794776@nixpkgs.nixlore.dev>
References: <284378@nixpkgs.nixlore.dev> <284378.rc1485794776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284378#discussion_r1536823017
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -56,18 +56,18 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.tests = [ raylib-games ];
>  
>    patches = [
> -    # Patch version in CMakeList to 4.5.0
> +    # Patch version in CMakeList to 5.0.0
>      # Remove this when updating to a new revision

> It's better to having something more descriptive like "please check that the output library matches the build version or update this patch"

Then let's go with that. The repo owner doesn't use cmake, so it's liable to happen again.
