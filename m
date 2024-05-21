From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rio-tiler: init at 6.6.1
Date: Tue, 21 May 2024 12:04:18 +0000
Message-ID: <312708.rc1608210534@nixpkgs.nixlore.dev>
In-Reply-To: <312708.patch.167be2d7714c@nixpkgs.nixlore.dev>
References: <312708@nixpkgs.nixlore.dev> <312708.patch.167be2d7714c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312708#discussion_r1608210534
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/morecantile/default.nix b/pkgs/development/python-modules/morecantile/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ flit ];
> +
> +  propagatedBuildInputs = [ attrs click pydantic pyproj ];
> +
> +  nativeCheckInputs = [ mercantile pytestCheckHook rasterio ];
> +

Is it possible to add `pythonImportsCheck` here ?
