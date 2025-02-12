From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ufbt: init at 0.2.5, flipperzero-toolchain: init at 39
Date: Wed, 12 Feb 2025 09:53:13 +0000
Message-ID: <381255.rc1952322948@nixpkgs.nixlore.dev>
In-Reply-To: <381255.patch.a906a22734bb@nixpkgs.nixlore.dev>
References: <381255@nixpkgs.nixlore.dev> <381255.patch.a906a22734bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381255#discussion_r1952322948
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufbt/package.nix b/pkgs/by-name/uf/ufbt/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ufbt";
> +  version = "0.2.5";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-pQI8pSn5X6ISJ2rlEIfe6je4g7PY8HhKITl1GemMvf8=";

```suggestion
    hash = "sha256-pQI8pSn5X6ISJ2rlEIfe6je4g7PY8HhKITl1GemMvf8=";
```
