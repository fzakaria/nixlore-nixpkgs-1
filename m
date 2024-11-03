From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cruft: init at 2.15.0
Date: Sun, 03 Nov 2024 10:47:27 +0000
Message-ID: <299346.rc1826952987@nixpkgs.nixlore.dev>
In-Reply-To: <299346.rc1798939703@nixpkgs.nixlore.dev>
References: <299346@nixpkgs.nixlore.dev> <299346.rc1798939703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299346#discussion_r1826952987
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  gitpython,
> +  lib,
> +  poetry-core,
> +  pytestCheckHook,
> +  pytest_7,
> +  typer,
> +}:
> +buildPythonPackage rec {

I would say it is more of an application than library, so moved it to `pkgs/by-name`

Also, did everything you proposed in review, thanks!
