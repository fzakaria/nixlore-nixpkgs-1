From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: 1.3.10 -> 1.4.0
Date: Sat, 23 Nov 2024 21:10:36 +0000
Message-ID: <358281.rc1855269312@nixpkgs.nixlore.dev>
In-Reply-To: <358281.patch.7b3680457aed@nixpkgs.nixlore.dev>
References: <358281@nixpkgs.nixlore.dev> <358281.patch.7b3680457aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358281#discussion_r1855269312
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
> @@ -139,7 +134,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postBuild = ''
> -    make docs
> +    make $makeFlags docs
>    '';
>  
>    installPhase = ''

Consider using `postInstall` instead of `make install`.
