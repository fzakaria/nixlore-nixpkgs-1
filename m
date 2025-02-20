From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.color-manager: init at 0-unstable-2024-11-15
Date: Thu, 20 Feb 2025 15:58:34 +0000
Message-ID: <368041.rc1963856824@nixpkgs.nixlore.dev>
In-Reply-To: <368041.patch.e32d5bd9a6d8@nixpkgs.nixlore.dev>
References: <368041@nixpkgs.nixlore.dev> <368041.patch.e32d5bd9a6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368041#discussion_r1963856824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basic-colormath/default.nix b/pkgs/development/python-modules/basic-colormath/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-p/uNuNg5kqKIkeMmX5sWY8umGAg0E4/otgQxhzIuo0E=";
> +  };
> +
> +  propagatedBuildInputs = [ pillow ];
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  build-system = [ setuptools ];

```suggestion
  build-system = [ setuptools setuptools-scm ];

  dependencies = [ pillow ];
```
