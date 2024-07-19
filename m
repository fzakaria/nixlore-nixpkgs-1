From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 19 Jul 2024 14:36:19 +0000
Message-ID: <328258.rc1684477249@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1683555262@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1683555262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1684477249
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

ahh I was under the impression that explicitly importing the hook wasn't needed anymore. Removed the comment and realphabetized.
