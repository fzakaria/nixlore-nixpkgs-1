From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flasgger: fix build
Date: Sat, 30 Aug 2025 09:24:09 +0000
Message-ID: <391322.rc2311875967@nixpkgs.nixlore.dev>
In-Reply-To: <391322.rc2311734508@nixpkgs.nixlore.dev>
References: <391322@nixpkgs.nixlore.dev> <391322.rc2311734508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391322#discussion_r2311875967
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flasgger/default.nix b/pkgs/development/python-modules/flasgger/default.nix
> @@ -25,22 +25,9 @@ buildPythonPackage rec {
> [...]
>      repo = "flasgger";
>      rev = "v${version}";
> -    hash = "sha256-cYFMKZxpi69gVWqyZUltCL0ZwcfIABNsJKqAhN2TTSg=";
> +    hash = "sha256-ULEf9DJiz/S2wKlb/vjGto8VCI0QDcm0pkU5rlOwtiE=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

I polished up my local experimentation branch for adding `nixf-diagnose` to `treefmt` in #438559. This would be the way forward, I think.
