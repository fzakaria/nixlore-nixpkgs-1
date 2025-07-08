From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pyhdfe,linearmodels}: init at {0.2.0,6.1}
Date: Tue, 08 Jul 2025 20:12:53 +0000
Message-ID: <421758.rc2193360901@nixpkgs.nixlore.dev>
In-Reply-To: <421758.rc2191391827@nixpkgs.nixlore.dev>
References: <421758@nixpkgs.nixlore.dev> <421758.rc2191391827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421758#discussion_r2193360901
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhdfe/default.nix b/pkgs/development/python-modules/pyhdfe/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-UXVQHf4Nmq/zQZtPaLba4TShhpgPUBwPM+zCEa8qaKs=";
> +  };
> +
> +  dependencies = [
> +    numpy
> +    scipy
> +    setuptools

Sorry, this belongs in `build-system`, not `dependencies`. Fixed now.
