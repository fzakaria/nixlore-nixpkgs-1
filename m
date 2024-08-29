From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkPythonMetaPackage: init meta package function (and psycopg2-binary)
Date: Thu, 29 Aug 2024 14:26:28 +0000
Message-ID: <337621.rc1736335355@nixpkgs.nixlore.dev>
In-Reply-To: <337621.patch.8cd58c7e149b@nixpkgs.nixlore.dev>
References: <337621@nixpkgs.nixlore.dev> <337621.patch.8cd58c7e149b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337621#discussion_r1736335355
X-GitHub-Login: dotlambda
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

Inheriting `meta` doesn't make sense for the license, does it?
