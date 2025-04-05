From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:33:40 +0000
Message-ID: <391262.rc2029975208@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029975208
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-lib/default.nix b/pkgs/tools/inputmethods/m17n-lib/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    version = "1.8.4";
>  
>    src = fetchurl {
> -    url = "https://download.savannah.gnu.org/releases/m17n/m17n-lib-${version}.tar.gz";
> +    url = "mirror://savannah/m17n/${pname}-${version}.tar.gz";

Tested with `nix-build -A m17n_lib.src --check` ✅
