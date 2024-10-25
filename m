From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-ruff: init at 0.4.1
Date: Fri, 25 Oct 2024 16:04:14 +0000
Message-ID: <350635.rc1816976997@nixpkgs.nixlore.dev>
In-Reply-To: <350635.patch.df42b1b0c75d@nixpkgs.nixlore.dev>
References: <350635@nixpkgs.nixlore.dev> <350635.patch.df42b1b0c75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350635#discussion_r1816976997
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-ruff/default.nix b/pkgs/development/python-modules/pytest-ruff/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "0.4.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "pytest_ruff";
> +    hash = "sha256-LJow8V84TCKciBtS7IbPrx5505Uw3X3V8tauviePfrc=";
> +  };

Have you tried using the GH repo instead of Pypi ?
