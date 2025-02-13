From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipylab: init at 1.0.0
Date: Thu, 13 Feb 2025 10:39:51 +0000
Message-ID: <381707.rc1954256248@nixpkgs.nixlore.dev>
In-Reply-To: <381707.patch.e1430b00098d@nixpkgs.nixlore.dev>
References: <381707@nixpkgs.nixlore.dev> <381707.patch.e1430b00098d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381707#discussion_r1954256248
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipylab/default.nix b/pkgs/development/python-modules/ipylab/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"jupyterlab>=4.0.0,<5",' "" \
> +  '';
> +
> +  build-system = [ hatchling ];
> +
> +  env.HATCH_BUILD_NO_HOOKS = true;
> +

```suggestion

  pythonRelaxDeps = [
    "jupyerlab"
  ];

```
