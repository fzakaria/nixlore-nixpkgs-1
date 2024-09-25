From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Wed, 25 Sep 2024 08:09:26 +0000
Message-ID: <331011.rc1774767545@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1774767545
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/arocc/package.nix b/pkgs/development/compilers/arocc/package.nix
> @@ -13,13 +13,23 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ zig.hook ];
>  
> +  outputs = [
> +    "out"
> +    "lib"
> +  ];

This needs more explanation (in a comment or the commit message).
