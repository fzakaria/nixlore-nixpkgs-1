From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Tue, 24 Oct 2023 11:52:08 +0000
Message-ID: <261138.rc1370040336@nixpkgs.nixlore.dev>
In-Reply-To: <261138.rc1363814074@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.rc1363814074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1370040336
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-VskyVJhSzdz6/as4ILAgDHdCZ1vpIXnlnmIVs0DiZGc=";
>    };
>  
> +  patches = [
> +    ./remove_missing_FFTW3LibraryDepends.patch

I a modified form of the patch upstream: https://github.com/FFTW/fftw3/pull/338
You can use `fetchpatch` to get it from there.
