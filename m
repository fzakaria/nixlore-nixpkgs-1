From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 19 Jun 2024 23:12:22 +0000
Message-ID: <268378.rc1646747847@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1643719838@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1643719838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1646747847
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +, config
> +, gpuBackend ? (
> +  if config.cudaSupport
> +  then "cuda"
> +  else if config.rocmSupport
> +  then "rocm"
> +  else "none"
> +)

I've worked past my issue and the fix does indeed work for me.
