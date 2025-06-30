From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.geotorch: init at 0.3.0
Date: Mon, 30 Jun 2025 20:19:40 +0000
Message-ID: <421275.rc2175824510@nixpkgs.nixlore.dev>
In-Reply-To: <421275.patch.114fa50a1e2d@nixpkgs.nixlore.dev>
References: <421275@nixpkgs.nixlore.dev> <421275.patch.114fa50a1e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421275#discussion_r2175824510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geotorch/default.nix b/pkgs/development/python-modules/geotorch/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "geotorch" ];
> +
> +  dependencies = [
> +    torch
> +  ];
> +

```suggestion
  dependencies = [
    torch
  ];
  
  pythonImportsCheck = [ "geotorch" ];
```
