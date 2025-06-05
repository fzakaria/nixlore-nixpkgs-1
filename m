From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Thu, 05 Jun 2025 16:54:48 +0000
Message-ID: <414273.rc2129325631@nixpkgs.nixlore.dev>
In-Reply-To: <414273.patch.5d647bfcce74@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.patch.5d647bfcce74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2129325631
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knot-floer-homology/default.nix b/pkgs/development/python-modules/knot-floer-homology/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  setuptools,
> +  cython,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "knot-floer-homology";
> +  version = "1.2.2";
> +

```suggestion
```
