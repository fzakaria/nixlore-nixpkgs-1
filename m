From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xgi: init at 0.10
Date: Fri, 25 Apr 2025 22:41:41 +0000
Message-ID: <400191.rc2060971124@nixpkgs.nixlore.dev>
In-Reply-To: <400191.patch.c26204cc5291@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev> <400191.patch.c26204cc5291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191#discussion_r2060971124
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgi/default.nix b/pkgs/development/python-modules/xgi/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-0QchgZ1Egcx5/8vSJPGLlN13A0KC+Q3dbAhWVB77Hdk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    setuptools

`setuptools` & `hatchling` should be in `build-system`, package dependencies in `dependencies`
