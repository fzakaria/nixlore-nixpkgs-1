From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Mon, 22 Jul 2024 18:05:26 +0000
Message-ID: <328258.rc1686937168@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1685325675@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1685325675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1686937168
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -62,51 +78,42 @@ buildPythonPackage rec {
> [...]
>      packaging
>      setuptools
>      torch
>      wheel
>      which
> +    cmake
> +    ninja
> +    pythonRelaxDepsHook #unclear why this is needed, but it seems to be

we encountered relaxDeps mysteriously not working for vllm previously here: https://github.com/NixOS/nixpkgs/pull/326145#discussion_r1672795111
