From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.geoarrow-pandas: init at 0.1.2
Date: Thu, 17 Oct 2024 21:21:55 +0000
Message-ID: <349312.rc1805447751@nixpkgs.nixlore.dev>
In-Reply-To: <349312.patch.a06ca42c14d0@nixpkgs.nixlore.dev>
References: <349312@nixpkgs.nixlore.dev> <349312.patch.a06ca42c14d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349312#discussion_r1805447751
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    owner = "geoarrow";
> +    rev = "refs/tags/geoarrow-pyarrow-${version}";
> +    hash = "sha256-Ni+GKTRhRDRHip1us3OZPuUhHQCNU7Nap865T/+CU8Y=";
> +  };
> +
> +  sourceRoot = "${src.name}/geoarrow-pyarrow";
> +
> +  nativeBuildInputs = [ setuptools-scm ];

```suggestion
  build-system = [ setuptools-scm ];
```
