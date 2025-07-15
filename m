From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-package-selection: init at 0.2.10
Date: Tue, 15 Jul 2025 11:23:15 +0000
Message-ID: <411183.rc2207209377@nixpkgs.nixlore.dev>
In-Reply-To: <411183.rc2207164758@nixpkgs.nixlore.dev>
References: <411183@nixpkgs.nixlore.dev> <411183.rc2207164758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411183#discussion_r2207209377
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-package-selection/default.nix b/pkgs/development/python-modules/colcon-package-selection/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    colcon
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-cov

Before I do that and make the same mistake that already happened with the other package, where you absolutely wanted to have `pytest-cov-stub`: Do you know that this is possible?
