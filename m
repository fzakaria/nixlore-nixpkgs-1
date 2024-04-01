From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Mon, 01 Apr 2024 09:57:34 +0000
Message-ID: <266467.rc1546174770@nixpkgs.nixlore.dev>
In-Reply-To: <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1546174770
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +, pytest
> +, pytest-xdist
> +, pytestCheckHook
> +}:
> +
> +let orbax-checkpoint = buildPythonPackage rec {
> +  pname = "orbax-checkpoint";
> +  version = "0.5.3";

The latest version is [0.5.7](https://pypi.org/project/orbax-checkpoint/0.5.7/).
