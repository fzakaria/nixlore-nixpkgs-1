From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gamdl: init at 2.4.2
Date: Sun, 25 May 2025 18:07:31 +0000
Message-ID: <410377.rc2106269445@nixpkgs.nixlore.dev>
In-Reply-To: <410377.rc2106187714@nixpkgs.nixlore.dev>
References: <410377@nixpkgs.nixlore.dev> <410377.rc2106187714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410377#discussion_r2106269445
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "pymp4";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-vJ53cyqKFD00w4qoYqVBgHFiRpOOS/PgdYXRklK3e7U=";
> +  };

How did you discover this? A quick skim over the source code didn't reveal anything _too_ out-of-the ordinary or particularly version-dependent, and [pypi](https://pypi.org/project/pymp4/) claims support for up to 3.11. That is still a bit out of date yes, but not so old as 3.9?
