From: "lucasnethaj" <lucasnethaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.5.0 -> 5.0
Date: Mon, 12 Feb 2024 07:48:33 +0000
Message-ID: <284378.rc1485827108@nixpkgs.nixlore.dev>
In-Reply-To: <284378.rc1485794776@nixpkgs.nixlore.dev>
References: <284378@nixpkgs.nixlore.dev> <284378.rc1485794776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284378#discussion_r1485827108
X-GitHub-Login: lucasnethaj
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

I don't understand why this is better. it's only necessary to update if they forget to add the build revision again in the release
