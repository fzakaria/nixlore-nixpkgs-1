From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.color-manager: init at 0-unstable-2024-11-15
Date: Fri, 21 Feb 2025 12:11:15 +0000
Message-ID: <368041.rc1965380226@nixpkgs.nixlore.dev>
In-Reply-To: <368041.patch.e32d5bd9a6d8@nixpkgs.nixlore.dev>
References: <368041@nixpkgs.nixlore.dev> <368041.patch.e32d5bd9a6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368041#discussion_r1965380226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basic-colormath/default.nix b/pkgs/development/python-modules/basic-colormath/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [ pillow ];
> +

Are we executing the tests?

https://github.com/ShayHill/basic_colormath/tree/main/tests
