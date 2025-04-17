From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.jax[lib]: 0.5.3 -> 0.6.0
Date: Thu, 17 Apr 2025 19:07:09 +0000
Message-ID: <399406.rc2049504025@nixpkgs.nixlore.dev>
In-Reply-To: <399406.patch.7ebfca6cb861@nixpkgs.nixlore.dev>
References: <399406@nixpkgs.nixlore.dev> <399406.patch.7ebfca6cb861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399406#discussion_r2049504025
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
> @@ -23,6 +23,14 @@ buildPythonPackage rec {
>      hash = "sha256-A1aCL/I89Blg9sNmIWQru4QJteUTN6+bhgrEJPmCrM0=";
>    };
>  
> +  # AttributeError: jax.core.Literal was removed in JAX v0.6.0. Use jax.extend.core.Literal instead,
> +  # and see https://docs.jax.dev/en/latest/jax.extend.html for details.

I propose that we create or find issues on these projects letting them know about these issues and then link them here. Not strictly necessary, but seems like the right thing to do.
