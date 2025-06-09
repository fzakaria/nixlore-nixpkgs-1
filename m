From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cope: 0-unstable-2024-03-27 -> 0-unstable-2025-06-20
Date: Mon, 09 Jun 2025 12:32:42 +0000
Message-ID: <414717.rc2135637113@nixpkgs.nixlore.dev>
In-Reply-To: <414717.rc2135074712@nixpkgs.nixlore.dev>
References: <414717@nixpkgs.nixlore.dev> <414717.rc2135074712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414717#discussion_r2135637113
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
> @@ -25,11 +25,13 @@ perlPackages.buildPerlPackage {
>      RegexpCommon
>      RegexpIPv6
>    ];
> -
>    postInstall = ''
> -    mkdir -p $out/bin
> -    mv $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto/share/dist/Cope/* $out/bin/
> +    mkdir -p $out/bin $out/bin/bin-cope

Thanks for the feedback, I'll refactor the code a bit to make that work.
