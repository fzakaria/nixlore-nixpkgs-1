From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:31:42 +0000
Message-ID: <391262.rc2029974963@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029974963
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/storeBackup/package.nix b/pkgs/by-name/st/storeBackup/package.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ perl ];
>  
>    src = fetchurl {
> -    url = "https://download.savannah.gnu.org/releases/storebackup/storeBackup-${version}.tar.bz2";
> +    url = "mirror://savannah/storebackup/storeBackup-${version}.tar.bz2";

Tested with `nix-build -A storeBackup.src --check` ✅
