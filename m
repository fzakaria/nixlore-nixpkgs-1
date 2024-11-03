From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frozen-bubble: fix build
Date: Sun, 03 Nov 2024 12:49:00 +0000
Message-ID: <353296.rc1826975255@nixpkgs.nixlore.dev>
In-Reply-To: <353296.patch.a3f2813995db@nixpkgs.nixlore.dev>
References: <353296@nixpkgs.nixlore.dev> <353296.patch.a3f2813995db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353296#discussion_r1826975255
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frozen-bubble/package.nix b/pkgs/by-name/fr/frozen-bubble/package.nix
> @@ -9,16 +9,25 @@
> [...]
>  perlPackages.buildPerlModule {
>    pname = "frozen-bubble";
>    version = "2.212";
>  
>    src = fetchurl {
>      url = "mirror://cpan/authors/id/K/KT/KTHAKORE/Games-FrozenBubble-2.212.tar.gz";
> -    sha256 = "721e04ff69c5233060656bfbf4002aa1aeadd96c95351f0c57bb85b6da35a305";
> +    hash = "sha256-ch4E/2nFIzBgZWv79AAqoa6t2WyVNR8MV7uFtto1owU=";

This is unrelated to fixing the build.
