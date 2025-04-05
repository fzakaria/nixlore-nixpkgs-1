From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:34:26 +0000
Message-ID: <391262.rc2029975278@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029975278
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    version = "0.9.16";
>  
>    src = fetchurl {
> -    url = "https://download.savannah.gnu.org/releases/m17n/${pname}-${version}.tar.gz";
> +    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";

Tested with `nix-build -A libotf.src --check` ✅ 

(the file organization here is nuts)
