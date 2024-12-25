From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.virtual-glob: init at 0.2.0
Date: Wed, 25 Dec 2024 03:41:44 +0000
Message-ID: <367475.rc1897078622@nixpkgs.nixlore.dev>
In-Reply-To: <367475.patch.ccc74115160d@nixpkgs.nixlore.dev>
References: <367475@nixpkgs.nixlore.dev> <367475.patch.ccc74115160d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367475#discussion_r1897078622
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virtual-glob/default.nix b/pkgs/development/python-modules/virtual-glob/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "virtual_glob";
> +    inherit version;
> +    hash = "sha256-FoHK4giC3pWRxmO4LRVgGduWy1PBgMZkhTyhWpcHvdI=";
> +  };

Should probably switch to the [GitHub source](https://github.com/chrisjsewell/virtual-glob) as it contains tests (tests are commonly stripped from PyPI source releases)
