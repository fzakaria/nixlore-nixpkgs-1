From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bx-python: Drop nose dependency; modernize
Date: Mon, 29 Jul 2024 17:40:45 +0000
Message-ID: <330744.rc1695627449@nixpkgs.nixlore.dev>
In-Reply-To: <330744.rc1694988975@nixpkgs.nixlore.dev>
References: <330744@nixpkgs.nixlore.dev> <330744.rc1694988975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330744#discussion_r1695627449
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
> @@ -2,38 +2,51 @@
> [...]
> +    cython
> +  ];
>  
>    buildInputs = [ zlib ];
>  
>    propagatedBuildInputs = [
>      numpy
> +    oldest-supported-numpy

Moved it
