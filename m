From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octopus: fix build
Date: Fri, 17 Jan 2025 05:47:10 +0000
Message-ID: <374380.rc1919592244@nixpkgs.nixlore.dev>
In-Reply-To: <374380.patch.a381f040e9c0@nixpkgs.nixlore.dev>
References: <374380@nixpkgs.nixlore.dev> <374380.patch.a381f040e9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374380#discussion_r1919592244
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalapack/package.nix b/pkgs/by-name/sc/scalapack/package.nix
> @@ -76,6 +85,15 @@ stdenv.mkDerivation rec {
>    # sometimes fail due to this
>    checkFlags = [ "ARGS=--timeout 10000" ];
>  
> +  postFixup = ''
> +    find $dev/

Debug code that can be removed?
