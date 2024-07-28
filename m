From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.21.1
Date: Sun, 28 Jul 2024 20:45:45 +0000
Message-ID: <324293.rc1694321928@nixpkgs.nixlore.dev>
In-Reply-To: <324293.patch.ff09010af0e5@nixpkgs.nixlore.dev>
References: <324293@nixpkgs.nixlore.dev> <324293.patch.ff09010af0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324293#discussion_r1694321928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyzstd";
> +  version = "0.16.0";
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
please replace all occurrences of this
