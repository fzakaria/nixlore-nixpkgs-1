From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Wed, 18 Oct 2023 12:41:59 +0000
Message-ID: <261138.rc1363816201@nixpkgs.nixlore.dev>
In-Reply-To: <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1363816201
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/generic.nix b/pkgs/applications/graphics/krita/generic.nix
> @@ -18,27 +19,22 @@ mkDerivation rec {
> [...]
>  
>    patches = [
> -    (fetchpatch {
> -      name = "exiv2-0.28.patch";
> -      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/krita/-/raw/acd9a818660e86b14a66fceac295c2bab318c671/exiv2-0.28.patch";
> -      hash = "sha256-iD2pyid513ThJVeotUlVDrwYANofnEiZmWINNUm/saw=";
> -    })
> +    ./find_openjpeg.patch

Similarly to my comment re: the fftw patch - why do we need this, and can we get it upstreamed?
