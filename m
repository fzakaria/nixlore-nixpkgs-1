From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyghmi: init at 1.5.77
Date: Sun, 09 Mar 2025 17:03:41 +0000
Message-ID: <383866.rc1986371275@nixpkgs.nixlore.dev>
In-Reply-To: <383866.rc1986339098@nixpkgs.nixlore.dev>
References: <383866@nixpkgs.nixlore.dev> <383866.rc1986339098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383866#discussion_r1986371275
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyghmi";
> +  version = "1.5.76";
> +  pyproject = true;
> +
> +  src = fetchPypi {

I wasn't able to find any actively maintained GitHub mirror for this package, so maybe we still need to rely on PyPI for this package.
