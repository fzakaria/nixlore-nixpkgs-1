From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Sun, 09 Feb 2025 22:45:45 +0000
Message-ID: <378389.rc1948258292@nixpkgs.nixlore.dev>
In-Reply-To: <378389.rc1947309908@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.rc1947309908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r1948258292
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "logica";
> +  version = "1.3.14159265358";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-BC3pjy5jde/2MWvR2oMbli0C4GssV7hdIQ82Hpc2RAM=";
> +  };

The upstream project isn't buildable from github, only from pypi (e.g. there is no `setup.py` in the repo, but there is in the sdist from pypi). https://github.com/EvgSkv/logica

Space added
