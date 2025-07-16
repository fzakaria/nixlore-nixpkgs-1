From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdenlive and octave: add to release-cuda
Date: Wed, 16 Jul 2025 00:42:21 +0000
Message-ID: <414778.rc2208961395@nixpkgs.nixlore.dev>
In-Reply-To: <414778.rc2155360320@nixpkgs.nixlore.dev>
References: <414778@nixpkgs.nixlore.dev> <414778.rc2155360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414778#discussion_r2208961395
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -90,13 +90,15 @@ let
> [...]
>        lightgbm = linux;
>        llama-cpp = linux;
>        meshlab = linux;
>        mistral-rs = linux;
>        monado = linux; # Failed in https://github.com/NixOS/nixpkgs/pull/233581
>        noisetorch = linux;
>        obs-studio-plugins.obs-backgroundremoval = linux;
> +      octave = linux; # because depend on SuiteSparse which need rebuild when cuda enabled

I think using `octave` is fine.
