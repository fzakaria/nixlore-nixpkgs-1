From: "JulianFP" <JulianFP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx-jsonschema: init at 1.19.1
Date: Wed, 30 Oct 2024 23:09:35 +0000
Message-ID: <352098.rc1823576872@nixpkgs.nixlore.dev>
In-Reply-To: <352098.rc1823184716@nixpkgs.nixlore.dev>
References: <352098@nixpkgs.nixlore.dev> <352098.rc1823184716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352098#discussion_r1823576872
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jsonschema/default.nix b/pkgs/development/python-modules/sphinx-jsonschema/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  jsonpointer,
> +  pyyaml,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-jsonschema";
> +  version = "1.19.1";
> +

Hey thanks for the review! Just two quick questions: Isn't format = "setuptools" the default anyway, so what difference does it make adding it?
