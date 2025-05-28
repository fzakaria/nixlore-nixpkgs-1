From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plink: init at 2.4.6
Date: Wed, 28 May 2025 13:35:35 +0000
Message-ID: <411057.rc2111943340@nixpkgs.nixlore.dev>
In-Reply-To: <411057.rc2108978928@nixpkgs.nixlore.dev>
References: <411057@nixpkgs.nixlore.dev> <411057.rc2108978928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411057#discussion_r2111943340
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plink/default.nix b/pkgs/development/python-modules/plink/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "plink";
> +    tag = "${version}_as_released";
> +    hash = "sha256-+WUyQvQY9Fx47GikzJ4gcCpSIjvk5756FP0bDdF6Ack=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    sphinx

You would need to remove
https://github.com/3-manifolds/PLink/blob/5efbb4fc33ccef9564695595c8f0b549d36ad918/setup.py#L60
and tweak https://github.com/3-manifolds/PLink/blob/5efbb4fc33ccef9564695595c8f0b549d36ad918/pyproject.toml#L2 I think
