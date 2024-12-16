From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx-jsonschema: init at 1.19.1
Date: Mon, 16 Dec 2024 07:02:46 +0000
Message-ID: <352098.rc1886275677@nixpkgs.nixlore.dev>
In-Reply-To: <352098.patch.eda3fb95bd5c@nixpkgs.nixlore.dev>
References: <352098@nixpkgs.nixlore.dev> <352098.patch.eda3fb95bd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352098#discussion_r1886275677
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jsonschema/default.nix b/pkgs/development/python-modules/sphinx-jsonschema/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  jsonpointer,
> +  pyyaml,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-jsonschema";
> +  version = "1.19.1";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
I recently learned this is preferred even for setuptools packaged libraries.
