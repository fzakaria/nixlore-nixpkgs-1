From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytest-alembic: init at 0.11.1
Date: Sun, 08 Sep 2024 20:06:46 +0000
Message-ID: <340339.rc1749344241@nixpkgs.nixlore.dev>
In-Reply-To: <340339.patch.ab4114ed17a0@nixpkgs.nixlore.dev>
References: <340339@nixpkgs.nixlore.dev> <340339.patch.ab4114ed17a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340339#discussion_r1749344241
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-alembic/default.nix b/pkgs/development/python-modules/pytest-alembic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "schireson";
> +    repo = "pytest-alembic";
> +    rev = "v${version}";
> +    hash = "sha256-A+Nl+DAK8uhC3iOgS1i6x/nj9BJ0My3lpft+pRdoab8=";
> +  };
> +  pyproject = true;
> +  nativeBuildInputs = [ poetry-core ];

```suggestion
  build-system = [ poetry-core ];
```
use build-system for build-system.requires/setup_requires
