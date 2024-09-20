From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.flax: 0.8.5 -> 0.9.0
Date: Fri, 20 Sep 2024 14:34:34 +0000
Message-ID: <342970.rc1768741444@nixpkgs.nixlore.dev>
In-Reply-To: <342970.rc1767709088@nixpkgs.nixlore.dev>
References: <342970@nixpkgs.nixlore.dev> <342970.rc1767709088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342970#discussion_r1768741444
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treescope/default.nix b/pkgs/development/python-modules/treescope/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    absl-py
> +    jax
> +    jaxlib
> +    pytestCheckHook
> +    torch
> +  ] ++ optional-dependencies.test;

Fixed.
