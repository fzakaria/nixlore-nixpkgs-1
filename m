From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:28:32 +0000
Message-ID: <391262.rc2029974250@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029974250
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cuyo/package.nix b/pkgs/by-name/cu/cuyo/package.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation {
>    version = "2.1.0";
>  
>    src = fetchurl {
> -    url = "https://download.savannah.gnu.org/releases/cuyo/cuyo-2.1.0.tar.gz";
> +    url = "mirror://savannah/cuyo/cuyo-2.1.0.tar.gz";

Tested with `nix-build -A cuyo.src --check` ✅
