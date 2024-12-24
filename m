From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 24 Dec 2024 08:27:22 +0000
Message-ID: <367229.rc1896535375@nixpkgs.nixlore.dev>
In-Reply-To: <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1896535375
X-GitHub-Login: eveeifyeve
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

Can't you use a `fetchFromGitHub`?
