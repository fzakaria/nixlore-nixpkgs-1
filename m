From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add linkding package and module
Date: Sun, 27 Oct 2024 09:48:53 +0000
Message-ID: <289760.rc1818025846@nixpkgs.nixlore.dev>
In-Reply-To: <289760.patch.c9ac7aafe433@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev> <289760.patch.c9ac7aafe433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760#discussion_r1818025846
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    hash = "sha256-iaJSJxQLAEq3sjc3DmYoTQ+hwTN64s4Idnd/+LiL5kk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
