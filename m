From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 22:49:23 +0000
Message-ID: <336172.rc1724069085@nixpkgs.nixlore.dev>
In-Reply-To: <336172.patch.b655a05a9e4c@nixpkgs.nixlore.dev>
References: <336172@nixpkgs.nixlore.dev> <336172.patch.b655a05a9e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336172#discussion_r1724069085
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/braa/package.nix b/pkgs/by-name/br/braa/package.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>    version = "0.82";
>  
>    src = fetchzip {
> -    url = "http://s-tech.elsat.net.pl/${pname}/${pname}-${version}.tar.gz";
> +    url = "http://s-tech.elsat.net.pl/braa/braa-${version}.tar.gz";

lol
