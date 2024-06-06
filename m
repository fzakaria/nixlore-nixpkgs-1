From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.crossandra: init at 2.2.1
Date: Thu, 06 Jun 2024 14:44:07 +0000
Message-ID: <315973.rc1629688128@nixpkgs.nixlore.dev>
In-Reply-To: <315973.patch.c4b46f7c5445@nixpkgs.nixlore.dev>
References: <315973@nixpkgs.nixlore.dev> <315973.patch.c4b46f7c5445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315973#discussion_r1629688128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crossandra/default.nix b/pkgs/development/python-modules/crossandra/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "trag1c";
> +    repo = "crossandra";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-/JhrjXRH7Rs2bUil9HRneBC9wlVYEyfwivjzb+eyRv8=";
> +  };
> +
> +  build-system = [ setuptools mypy ];

It is very odd that mypy is here. I would rather patch it out of pyproject.toml
