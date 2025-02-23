From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-ta: init at 0.2.86
Date: Sun, 23 Feb 2025 15:02:11 +0000
Message-ID: <381120.rc1966806241@nixpkgs.nixlore.dev>
In-Reply-To: <381120.patch.e23f28805bbf@nixpkgs.nixlore.dev>
References: <381120@nixpkgs.nixlore.dev> <381120.patch.e23f28805bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381120#discussion_r1966806241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-ta/default.nix b/pkgs/development/python-modules/pandas-ta/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-1s4/u0oN596VIJD94Tb0am3P+WGosRv9ihD+OIMdIBE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pandas_ta/momentum/squeeze_pro.py \
> +      --replace-fail "import NaN" "import nan"
> +  '';
> +

```suggestion

  build-system = [ setuptools ];

```
