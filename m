From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.json-api-doc: init at 0.15.0
Date: Fri, 03 Jan 2025 22:09:06 +0000
Message-ID: <370382.rc1902203218@nixpkgs.nixlore.dev>
In-Reply-To: <370382.patch.0675fe18c7fa@nixpkgs.nixlore.dev>
References: <370382@nixpkgs.nixlore.dev> <370382.patch.0675fe18c7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370382#discussion_r1902203218
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyflick/default.nix b/pkgs/development/python-modules/pyflick/default.nix
> @@ -1,27 +1,36 @@
> [...]
>  
>  buildPythonPackage rec {
> -  pname = "pyflick";
> -  version = "0.0.2";
> -  format = "setuptools";
> -
> -  disabled = pythonOlder "3.6";
> +  pname = "py-flick";

https://github.com/ZephireNZ/PyFlick/blob/v1.1.2/pyproject.toml#L6

That should be pyflick.
