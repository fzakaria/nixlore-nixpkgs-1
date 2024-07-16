From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Tue, 16 Jul 2024 17:52:55 +0000
Message-ID: <327444.rc1679823941@nixpkgs.nixlore.dev>
In-Reply-To: <327444.patch.332c4cc64d15@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.patch.332c4cc64d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1679823941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-mpi/default.nix b/pkgs/development/python-modules/pytest-mpi/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    hash = "sha256-m3HTGLoPnYeg0oeIA1nzTzch7FtkuXTYpox4rRgo5MU=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +  dependencies = [
> +    pytest

We don't propagate pytest to make overrides to it easier. Please move it to buildInputs
