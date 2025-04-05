From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix and improve some `src`s
Date: Sat, 05 Apr 2025 21:29:10 +0000
Message-ID: <391262.rc2029974420@nixpkgs.nixlore.dev>
In-Reply-To: <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
References: <391262@nixpkgs.nixlore.dev> <391262.patch.da78730cf62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391262#discussion_r2029974420
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastjar/package.nix b/pkgs/by-name/fa/fastjar/package.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchzip {
>      pname = "fastjar-source";
>      inherit (finalAttrs) version;
> -    url = "https://download.savannah.gnu.org/releases/fastjar/fastjar-${finalAttrs.version}.tar.gz";
> +    url = "mirror://savannah/fastjar/fastjar-${finalAttrs.version}.tar.gz";

Tested with `nix-build -A fastjar.src --check` ✅
