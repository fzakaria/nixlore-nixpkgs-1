From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brax: init at 0.12.1, python3Packages.mujoco-mjx: init at 3.3.0, python3Packages.pytinyrenderer: init at 0.0.14
Date: Wed, 09 Apr 2025 08:25:01 +0000
Message-ID: <393394.rc2034774594@nixpkgs.nixlore.dev>
In-Reply-To: <393394.patch.4d62c8546862@nixpkgs.nixlore.dev>
References: <393394@nixpkgs.nixlore.dev> <393394.patch.4d62c8546862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393394#discussion_r2034774594
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytinyrenderer/default.nix b/pkgs/development/python-modules/pytinyrenderer/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pytinyrenderer"
> +  ];
> +

```suggestion

  # There are no tests in the pypi archive
  doCheck = false;

```

It is preferred to explicitly disable the `checkPhase` in this case.
