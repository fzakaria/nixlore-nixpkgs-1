From: "olus2000" <olus2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factor-lang: 0.98 -> 0.99
Date: Mon, 06 Nov 2023 08:12:53 +0000
Message-ID: <264231.rc1382909015@nixpkgs.nixlore.dev>
In-Reply-To: <264231.rc1381654045@nixpkgs.nixlore.dev>
References: <264231@nixpkgs.nixlore.dev> <264231.rc1381654045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264231#discussion_r1382909015
X-GitHub-Login: olus2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor99.nix b/pkgs/development/compilers/factor-lang/factor99.nix
> @@ -150,11 +150,6 @@ stdenv.mkDerivation {
>        done)> $out/lib/factor/ld.so.cache
>  
>      make -j$NIX_BUILD_CORES linux-x86-64
> -    printf "First build from upstream boot image\n" >&2
> -    ./build.sh bootstrap
> -    printf "Rebuild boot image\n" >&2
> -    ./factor -script -e='"unix-x86.64" USING: system bootstrap.image memory ; make-image save 0 exit'
> -    printf "Second build from local boot image\n" >&2

I must have somehow cloned a nixpkgs state that didn't include your commit. Of course these snippets should not be removed.
