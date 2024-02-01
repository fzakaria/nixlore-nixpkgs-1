From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Thu, 01 Feb 2024 08:11:01 +0000
Message-ID: <283842.rc1473968617@nixpkgs.nixlore.dev>
In-Reply-To: <283842.rc1473533736@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev> <283842.rc1473533736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842#discussion_r1473968617
X-GitHub-Login: CertainLach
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

Split xformers update, also added cuda support:
https://github.com/NixOS/nixpkgs/pull/285495
