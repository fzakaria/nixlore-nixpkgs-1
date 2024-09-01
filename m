From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Color transformation language init
Date: Sun, 01 Sep 2024 20:55:38 +0000
Message-ID: <338697.rc1740192818@nixpkgs.nixlore.dev>
In-Reply-To: <338697.rc1740179383@nixpkgs.nixlore.dev>
References: <338697@nixpkgs.nixlore.dev> <338697.rc1740179383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338697#discussion_r1740192818
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35365,6 +35365,10 @@ with pkgs;
>    art = callPackage ../by-name/ar/art/package.nix {
>      fftw = fftwSinglePrec;
>    };
> +  
> +  aces-container = callPackage ../by-name/ac/aces-container/package.nix { };
> +  
> +  color-transformation-language = callPackage ../by-name/co/color-transformation-language/package.nix { };

This feedback wasn't addressed, marking as unresolved.
