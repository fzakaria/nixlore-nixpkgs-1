From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Wed, 31 Jan 2024 22:16:20 +0000
Message-ID: <283842.rc1473533736@nixpkgs.nixlore.dev>
In-Reply-To: <283842.r1854928178@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev> <283842.r1854928178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842#discussion_r1473533736
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -150,7 +150,7 @@ buildPythonPackage rec {
>    # ];
>  
>    # Ultimately, torch is our test suite:
> -  passthru.tests = { inherit torchWithRocm; };
> +  passthru.tests = { inherit torch; };

Perhaps you should split this and the the xformers change into another pr.
