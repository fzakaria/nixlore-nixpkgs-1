From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Mon, 21 Apr 2025 00:53:47 +0000
Message-ID: <388735.rc2051849562@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2050287083@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2050287083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2051849562
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # build-system
> +  setuptools,
> +  setuptools-scm,
> +
> +  accelerate,
> +  build,
> +  datasets,
> +  deepspeed ? null,

No, if you checked you will notice it's partially written in CUDA.
so there are NVIDIA GPUs that are supported.
