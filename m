From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 18 Jul 2024 22:04:53 +0000
Message-ID: <328258.rc1683555262@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1683555262
X-GitHub-Login: samuela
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

why not maintain alphabetical order?
