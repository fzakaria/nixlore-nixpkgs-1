From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Wed, 31 Jan 2024 22:00:07 +0000
Message-ID: <283842.rc1473518970@nixpkgs.nixlore.dev>
In-Reply-To: <283842.patch.dac6982f9125@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev> <283842.patch.dac6982f9125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842#discussion_r1473518970
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +, rocmSupport ? config.rocmSupport
> +, rocmPackages ? {}
> +, gpuTargets ? []
> +}:
> +
> +let
> +  version = "0.2.6";

Could you update this to v0.3.0?
