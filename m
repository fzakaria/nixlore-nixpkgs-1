From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.asciicast: fix build
Date: Mon, 04 Mar 2024 11:35:08 +0000
Message-ID: <291604.rc1511018237@nixpkgs.nixlore.dev>
In-Reply-To: <291604.rc1510406080@nixpkgs.nixlore.dev>
References: <291604@nixpkgs.nixlore.dev> <291604.rc1510406080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291604#discussion_r1511018237
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -309,6 +309,7 @@ let
>    };
>  
>    packagesWithNativeBuildInputs = {
> +    asciicast = [ pkgs.lzma.dev pkgs.bzip2.dev pkgs.zlib.dev pkgs.icu.dev ];

Ok, I thought that these were only needed to compile the package itself, so they’re needed at runtime as well? Where do you see that?
