From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spherogram: init at 2.2.1
Date: Thu, 05 Jun 2025 17:55:52 +0000
Message-ID: <414273.rc2129608326@nixpkgs.nixlore.dev>
In-Reply-To: <414273.patch.fc29fe854a2a@nixpkgs.nixlore.dev>
References: <414273@nixpkgs.nixlore.dev> <414273.patch.fc29fe854a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414273#discussion_r2129608326
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy-15-knots/default.nix b/pkgs/development/python-modules/snappy-15-knots/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  setuptools,
> +  snappy-manifolds,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "snappy-15-knots";
> +  version = "1.2.1";
> +

```suggestion
```
Please make sure to also remove all other occurrences.
