From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: 1.18.1 -> 1.20.1; eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Sat, 08 Feb 2025 17:44:46 +0000
Message-ID: <364362.rc1947915012@nixpkgs.nixlore.dev>
In-Reply-To: <364362.patch.10c193946760@nixpkgs.nixlore.dev>
References: <364362@nixpkgs.nixlore.dev> <364362.patch.10c193946760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364362#discussion_r1947915012
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn-frontend/default.nix b/pkgs/development/cuda-modules/cudnn-frontend/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    cuda_cudart
> +  ];
> +
> +  # nlohmann_json should be the only vendored dependency.
> +  postPatch = ''

not a blocker, nit; lift `postPatch` to after `src`/`patches`
