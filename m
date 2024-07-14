From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dukpy: init at 0.4.0
Date: Sun, 14 Jul 2024 02:04:57 +0000
Message-ID: <326984.rc1676994758@nixpkgs.nixlore.dev>
In-Reply-To: <326984.patch.bc2251120c00@nixpkgs.nixlore.dev>
References: <326984@nixpkgs.nixlore.dev> <326984.patch.bc2251120c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326984#discussion_r1676994758
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dukpy/default.nix b/pkgs/development/python-modules/dukpy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Z37HEC0cHFEffvkYB46AmXeNvOp8rz1qKipy9yqi0TU=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
