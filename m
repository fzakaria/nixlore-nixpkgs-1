From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-modules.appengine-python-standard: init
Date: Mon, 10 Feb 2025 05:08:14 +0000
Message-ID: <380457.rc1948401478@nixpkgs.nixlore.dev>
In-Reply-To: <380457.patch.1d55a4e298de@nixpkgs.nixlore.dev>
References: <380457@nixpkgs.nixlore.dev> <380457.patch.1d55a4e298de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380457#discussion_r1948401478
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appengine-python-standard/default.nix b/pkgs/development/python-modules/appengine-python-standard/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    repo = "appengine-python-standard";
> +    tag = "v${version}";
> +    hash = "sha256-XsqBhuSKm0OvvhT/BNWo4ca5FKrVVIsSVsHaXHNn16s=";
> +  };
> +
> +  dependencies = [
> +    # Required to build the wheel
> +    setuptools

if it's not required at runtime, this should go in `build-system` instead.
