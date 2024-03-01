From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.asciicast: fix build
Date: Fri, 01 Mar 2024 23:44:27 +0000
Message-ID: <291604.rc1509682635@nixpkgs.nixlore.dev>
In-Reply-To: <291604.rc1509658809@nixpkgs.nixlore.dev>
References: <291604@nixpkgs.nixlore.dev> <291604.rc1509658809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291604#discussion_r1509682635
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -309,6 +309,7 @@ let
>    };
>  
>    packagesWithNativeBuildInputs = {
> +    asciicast = [ pkgs.lzma pkgs.bzip2 pkgs.zlib pkgs.icu ];

Just we use `with`? I was under the impression that this should be avoided in favour of explicitly citing the namespace.
