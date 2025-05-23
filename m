From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Fri, 23 May 2025 09:19:15 +0000
Message-ID: <409244.rc2104186634@nixpkgs.nixlore.dev>
In-Reply-To: <409244.rc2099111680@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev> <409244.rc2099111680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#discussion_r2104186634
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> + fetchPypi,
> + pymupdf
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pymupdf4llm";
> +  version = "0.0.24";
> +

I added `pyproject = true` and `build-system = [ setuptools ]`.
The above error was caused by missing `build-system` and deps version unmatch.
