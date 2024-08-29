From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkPythonMetaPackage: init meta package function (and psycopg2-binary)
Date: Thu, 29 Aug 2024 15:19:30 +0000
Message-ID: <337621.rc1736467010@nixpkgs.nixlore.dev>
In-Reply-To: <337621.rc1736335355@nixpkgs.nixlore.dev>
References: <337621@nixpkgs.nixlore.dev> <337621.rc1736335355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337621#discussion_r1736467010
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/meta-package.nix b/pkgs/development/interpreters/python/meta-package.nix
> @@ -0,0 +1,58 @@
> [...]
> +}:
> +{
> +  pname,
> +  version,
> +  dependencies ? [ ],
> +  optional-dependencies ? { },
> +  passthru ? { },
> +  meta ? { },

That's a bit of a philosophical question :sweat_smile: 

Either we consider it as `psycopg2-binary` functionality provided by `psycopg2`, under the license terms of `psycopg2`.
Or we leave it empty, just inheriting homepage & description. I'm OK with either.
