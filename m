From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Wed, 22 May 2024 12:41:05 +0000
Message-ID: <312866.rc1609878880@nixpkgs.nixlore.dev>
In-Reply-To: <312866.patch.75cedf7fb09d@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev> <312866.patch.75cedf7fb09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#discussion_r1609878880
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-extra-fields/default.nix b/pkgs/development/python-modules/drf-extra-fields/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-1+WLj2BDIjMyi4pkgx5Q6l0Fky08tjrej+ZsDT0hrFs=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
