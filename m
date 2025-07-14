From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdenlive and octave: add to release-cuda
Date: Mon, 14 Jul 2025 17:02:18 +0000
Message-ID: <414778.rc2205397656@nixpkgs.nixlore.dev>
In-Reply-To: <414778.rc2155360320@nixpkgs.nixlore.dev>
References: <414778@nixpkgs.nixlore.dev> <414778.rc2155360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414778#discussion_r2205397656
X-GitHub-Login: hatch01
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

So do you think I should add SuiteParse instead ?
