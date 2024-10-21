From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.geoarrow-pandas: init at 0.1.2
Date: Mon, 21 Oct 2024 20:41:10 +0000
Message-ID: <349312.rc1809500685@nixpkgs.nixlore.dev>
In-Reply-To: <349312.patch.17b05c63e87a@nixpkgs.nixlore.dev>
References: <349312@nixpkgs.nixlore.dev> <349312.patch.17b05c63e87a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349312#discussion_r1809500685
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-pandas/default.nix b/pkgs/development/python-modules/geoarrow-pandas/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "geoarrow";
> +    rev = "refs/tags/geoarrow-pandas-${version}";
> +    hash = "sha256-Ni+GKTRhRDRHip1us3OZPuUhHQCNU7Nap865T/+CU8Y=";
> +  };
> +
> +  sourceRoot = "${src.name}/geoarrow-pandas";
> +
> +  nativeBuildInputs = [ setuptools-scm ];

```suggestion
  build-system = [ setuptools-scm ];
```
