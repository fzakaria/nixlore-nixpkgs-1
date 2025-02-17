From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings: 2.2.4 -> 2.4.1
Date: Mon, 17 Feb 2025 11:01:15 +0000
Message-ID: <377610.rc1958038168@nixpkgs.nixlore.dev>
In-Reply-To: <377610.rc1938916424@nixpkgs.nixlore.dev>
References: <377610@nixpkgs.nixlore.dev> <377610.rc1938916424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377610#discussion_r1958038168
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wings/package.nix b/pkgs/by-name/wi/wings/package.nix
> @@ -25,31 +52,49 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p priv
> +    cd c_src
> +    make
> +    cd ..
> +  '';
>  
>    # I did not test the *cl* part. I added the -pa just by imitation.
>    installPhase = ''

Still missing.

In `buildPhase` too.
