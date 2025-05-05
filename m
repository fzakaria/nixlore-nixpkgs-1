From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-cmake: add updateScript, 4.1.1 -> 4.2.0
Date: Mon, 05 May 2025 06:52:55 +0000
Message-ID: <404235.rc2072922634@nixpkgs.nixlore.dev>
In-Reply-To: <404235.patch.8f60526ee7f6@nixpkgs.nixlore.dev>
References: <404235@nixpkgs.nixlore.dev> <404235.patch.8f60526ee7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404235#discussion_r2072922634
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -30,6 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ python3 ];
> +
> +  # 98% tests passed, 1 tests failed out of 44
> +  # 44 - c_child_requires_c_nodep (Failed)
> +  doCheck = false;
> +

```nix
doCheck = true;
```
Why does 1 of 44 tests fail?
