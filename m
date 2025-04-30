From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xgi: init at 0.10
Date: Wed, 30 Apr 2025 09:27:56 +0000
Message-ID: <400191.rc2068272672@nixpkgs.nixlore.dev>
In-Reply-To: <400191.rc2060971124@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev> <400191.rc2060971124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191#discussion_r2068272672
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

Haven't seen it in a while, yeah you are right
