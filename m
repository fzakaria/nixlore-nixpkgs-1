From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drf-pydantic: init at 2.7.1
Date: Tue, 15 Jul 2025 03:00:54 +0000
Message-ID: <411728.rc2206181049@nixpkgs.nixlore.dev>
In-Reply-To: <411728.rc2156670835@nixpkgs.nixlore.dev>
References: <411728@nixpkgs.nixlore.dev> <411728.rc2156670835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411728#discussion_r2206181049
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-pydantic/default.nix b/pkgs/development/python-modules/drf-pydantic/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "georgebv";
> +    repo = "drf-pydantic";
> +    rev = version;
> +    hash = "sha256-ABtSoxj/+HHq4hj4Yb6bEiyOl00TCO/9tvBzhv6afxM=";
> +  };
> +
> +  build-system = [
> +    setuptools

This should reflect the `build-system` section in `pyproject.toml`, hence `setuptools` is not required and should be removed.

https://github.com/georgebv/drf-pydantic/blob/6f99a07e87fb3f94974bc7d145923d3e4f2e0cb7/pyproject.toml#L37-L39
