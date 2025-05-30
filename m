From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.6.10 -> 0.6.11
Date: Fri, 30 May 2025 04:38:10 +0000
Message-ID: <411499.rc2115124155@nixpkgs.nixlore.dev>
In-Reply-To: <411499.rc2109985524@nixpkgs.nixlore.dev>
References: <411499@nixpkgs.nixlore.dev> <411499.rc2109985524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411499#discussion_r2115124155
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette-compress/default.nix b/pkgs/development/python-modules/starlette-compress/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dependencies = [
> +    brotli
> +    brotlicffi
> +    starlette
> +    zstandard
> +  ];
> +
> +  pythonImportsCheck = [ "starlette_compress" ];

The package tests can be run simply with the standard `pytest` command. No special configuration is needed.
