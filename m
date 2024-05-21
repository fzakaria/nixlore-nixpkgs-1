From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rio-tiler: init at 6.6.1
Date: Tue, 21 May 2024 12:08:31 +0000
Message-ID: <312708.rc1608215808@nixpkgs.nixlore.dev>
In-Reply-To: <312708.patch.6f0396177b65@nixpkgs.nixlore.dev>
References: <312708@nixpkgs.nixlore.dev> <312708.patch.6f0396177b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312708#discussion_r1608215808
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-KsrgilcNK2ufPKrhtGdf8mdlFzhsHB2jHN+WDlZqabc=";
> +  };
> +
> +  nativeBuildInputs = [ cython setuptools ];
> +
> +  propagatedBuildInputs = [ oldest-supported-numpy ];
> +
> +  doCheck = false;

Why disabling `doCheck` is needed here ?
