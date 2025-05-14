From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-tippy: init at 0.4.3
Date: Wed, 14 May 2025 23:06:32 +0000
Message-ID: <406963.rc2089884726@nixpkgs.nixlore.dev>
In-Reply-To: <406963.patch.12ed9e2343b0@nixpkgs.nixlore.dev>
References: <406963@nixpkgs.nixlore.dev> <406963.patch.12ed9e2343b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406963#discussion_r2089884726
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-tippy/default.nix b/pkgs/development/python-modules/sphinx-tippy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0.4.3";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "sphinx_tippy";
> +    inherit version;
> +    hash = "sha256-JVq+4K7YCF/bmrDMWVzXpFdIrn9GYhVuUAoXo/c61j0=";
> +  };

fetchFromGitHub is preferred unless there is a good reason to use Pypi
