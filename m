From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Pacakges.fenics-dolfinx: init at 0.9.0.post1
Date: Thu, 08 May 2025 00:03:00 +0000
Message-ID: <404613.rc2078681767@nixpkgs.nixlore.dev>
In-Reply-To: <404613.patch.0c3ed24d1e7e@nixpkgs.nixlore.dev>
References: <404613@nixpkgs.nixlore.dev> <404613.patch.0c3ed24d1e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404613#discussion_r2078681767
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics-ffcx/default.nix b/pkgs/development/python-modules/fenics-ffcx/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    sympy
> +    numba
> +    pytestCheckHook
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-error=unused-command-line-argument";

`stdenv.cc.isClang`?
