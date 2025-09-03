From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 03 Sep 2025 13:02:41 +0000
Message-ID: <405028.rc2318913352@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2318913352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phidget22/default.nix b/pkgs/development/python-modules/phidget22/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +let
> +  pname = "phidget22";
> +  version = "1.22.20250714";
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
