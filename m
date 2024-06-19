From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mathutils: init at 3.3.0
Date: Wed, 19 Jun 2024 20:13:12 +0000
Message-ID: <320946.rc1646651529@nixpkgs.nixlore.dev>
In-Reply-To: <320946.patch.e7fd430bd4d3@nixpkgs.nixlore.dev>
References: <320946@nixpkgs.nixlore.dev> <320946.patch.e7fd430bd4d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320946#discussion_r1646651529
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "mathutils";
> +  version = "3.3.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters

even for projects that don't use pyproject.toml it will use pypa build hooks
