From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Sat, 28 Dec 2024 22:58:05 +0000
Message-ID: <367229.rc1899031012@nixpkgs.nixlore.dev>
In-Reply-To: <367229.rc1896535375@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.rc1896535375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1899031012
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -141,9 +148,9 @@ let
> [...]
>  
> -  fish = stdenv.mkDerivation rec {
> +  fish = stdenv.mkDerivation (finalAttrs: {
>      pname = "fish";
> -    version = "3.7.1";
> +    version = "4.0b1";
>  
>      src = fetchurl {

There was a bit more to it. I ran into an issue with fish_indent_lexer, and I'm not sure why upstream didn't run into this. I'll send the patch upstream in any case to see what they say.
