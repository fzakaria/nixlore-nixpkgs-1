From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:31:16 +0000
Message-ID: <391262.rc2029974816@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029974816
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skribilo/package.nix b/pkgs/by-name/sk/skribilo/package.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "0.10.0";
>  
>    src = fetchurl {
> -    url = "http://download.savannah.nongnu.org/releases/skribilo/skribilo-${finalAttrs.version}.tar.gz";
> +    url = "mirror://savannah/skribilo/skribilo-${finalAttrs.version}.tar.gz";

Tested with `nix-build -A skribilo.src --check` ✅
