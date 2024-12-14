From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscap: 1.3.10 -> 1.4.0
Date: Sat, 14 Dec 2024 11:21:38 +0000
Message-ID: <358281.rc1885035431@nixpkgs.nixlore.dev>
In-Reply-To: <358281.rc1855269312@nixpkgs.nixlore.dev>
References: <358281@nixpkgs.nixlore.dev> <358281.rc1855269312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358281#discussion_r1885035431
X-GitHub-Login: xanderio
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

This is unrelated to this PR, please create a separated PR if you want to change this.
