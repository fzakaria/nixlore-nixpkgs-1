From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove with lib Part 4
Date: Sat, 07 Jun 2025 12:14:57 +0000
Message-ID: <414605.rc2133791127@nixpkgs.nixlore.dev>
In-Reply-To: <414605.patch.c6729488de63@nixpkgs.nixlore.dev>
References: <414605@nixpkgs.nixlore.dev> <414605.patch.c6729488de63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414605#discussion_r2133791127
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucap/modelgen-verilog.nix b/pkgs/by-name/gn/gnucap/modelgen-verilog.nix
> @@ -35,13 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      description = "gnucap modelgen to preprocess, parse and dump vams files";
>      homepage = "http://www.gnucap.org/";
> -    changelog = "https://git.savannah.gnu.org/cgit/gnucap.git/plain/NEWS?h=v${version}";
> +    changelog = "https://git.savannah.gnu.org/cgit/gnucap.git/plain/NEWS?h=v${finalAttrs.version}";

I just want to take a moment and thank @liberodark and also @drupol for the swift response and merge. 

Without their efforts, a lot of the package metadata would have still pointed to wrong changelog link.
