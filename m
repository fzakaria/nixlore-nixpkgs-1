From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:38:19 +0000
Message-ID: <600199.rc4874922909@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.c27e2aaa4449@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.c27e2aaa4449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874922909
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153819.rVr5Ilm1ln96Vh-ExzKCxL9oqFVAWNx2XC6sC6OP9R4@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  pythonRemoveDeps = [
> +    "py"
> +    "pytest"
> +    "pytest-benchmark"
> +    "pytest-cov"
> +    "pytest-xdist"
> +  ];
> +  nativeCheckInputs = [

```suggestion
  ];
  
  nativeCheckInputs = [
```
