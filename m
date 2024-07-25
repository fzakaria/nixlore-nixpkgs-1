From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 25 Jul 2024 20:16:41 +0000
Message-ID: <328258.rc1692063905@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1692029645@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1692029645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1692063905
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -34,65 +44,61 @@
> [...]
>  
>    nativeBuildInputs = [
> +    cmake
>      ninja
>      packaging
> +    pythonRelaxDepsHook
>      setuptools
>      torch

> Maybe one of those 'let the user bring their own torch' ideas a la the current torchmetrics?

I rather meant that vllm likely needs the host platform's torch, not the build platform's
