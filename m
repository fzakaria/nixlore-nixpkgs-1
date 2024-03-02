From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.asciicast: fix build
Date: Sat, 02 Mar 2024 00:04:02 +0000
Message-ID: <291604.rc1509703939@nixpkgs.nixlore.dev>
In-Reply-To: <291604.rc1509658809@nixpkgs.nixlore.dev>
References: <291604@nixpkgs.nixlore.dev> <291604.rc1509658809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291604#discussion_r1509703939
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

yes, that's a good point, just did it :+1:
