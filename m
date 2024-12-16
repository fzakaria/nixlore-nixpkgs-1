From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx-jsonschema: init at 1.19.1
Date: Mon, 16 Dec 2024 07:03:10 +0000
Message-ID: <352098.rc1886276086@nixpkgs.nixlore.dev>
In-Reply-To: <352098.patch.eda3fb95bd5c@nixpkgs.nixlore.dev>
References: <352098@nixpkgs.nixlore.dev> <352098.patch.eda3fb95bd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352098#discussion_r1886276086
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jsonschema/default.nix b/pkgs/development/python-modules/sphinx-jsonschema/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "sphinx-jsonschema";
> +    sha256 = "sha256-sjhf4ces8udZFSrv7QyxfJIGRbKnXJk0AAycUo59U8E=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  build-system = [ setuptools ];

  dependencies = [
```
