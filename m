From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Wed, 24 Jul 2024 19:15:24 +0000
Message-ID: <328258.rc1690309973@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1690260219@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1690260219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1690309973
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -34,65 +44,61 @@
>    rocmSupport ? config.rocmSupport,
>    rocmPackages ? { },
>    gpuTargets ? [ ],
> -}:
> +}@args:

that was the original approach see https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1684482396
