From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Sun, 12 Jul 2026 15:33:01 +0000
Message-ID: <378389.rc3566587889@nixpkgs.nixlore.dev>
In-Reply-To: <378389.rc3550400631@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.rc3550400631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r3566587889
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "logica";
> +  version = "1.3.14159265358";
> +
> +  # This package is not buildable from the GitHub repo (no setup.py),

I've updated to build from github and run tests
