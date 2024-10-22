From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-tb-profiler: 0.3.1 -> 0.4.0
Date: Tue, 22 Oct 2024 16:04:23 +0000
Message-ID: <350261.rc1811010555@nixpkgs.nixlore.dev>
In-Reply-To: <350261.rc1809842274@nixpkgs.nixlore.dev>
References: <350261@nixpkgs.nixlore.dev> <350261.rc1809842274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350261#discussion_r1811010555
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-tb-profiler/default.nix b/pkgs/development/python-modules/torch-tb-profiler/default.nix
> @@ -43,14 +42,16 @@ buildPythonPackage rec {
> [...]
>      "test_tensorboard_with_symlinks"
> +    "test_autograd_api"
> +    "test_profiler_api_with_record_shapes_memory_stack"
> +    "test_profiler_api_without_record_shapes_memory_stack"
> +    "test_profiler_api_without_step"
>    ];
>  
> -  pythonImportsCheck = [ "torch_tb_profiler" ];

`pythonImportsCheck` has now been reintroduced in line 39. Let's keep it here so as to not mess up the git blame.
