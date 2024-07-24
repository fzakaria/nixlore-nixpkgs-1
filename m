From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Wed, 24 Jul 2024 19:15:41 +0000
Message-ID: <328258.rc1690310226@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1690261742@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1690261742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1690310226
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairports/default.nix b/pkgs/development/python-modules/pyairports/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  fetchPypi,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyairports";
> +  version = "2.1.1";
> +  format = "pyproject";

good point, will switch.
