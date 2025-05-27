From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.6.10 -> 0.6.11
Date: Tue, 27 May 2025 19:10:57 +0000
Message-ID: <411499.rc2109985524@nixpkgs.nixlore.dev>
In-Reply-To: <411499.patch.0e64b8d5672d@nixpkgs.nixlore.dev>
References: <411499@nixpkgs.nixlore.dev> <411499.patch.0e64b8d5672d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411499#discussion_r2109985524
X-GitHub-Login: drupol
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

Are there any tests to run ?
