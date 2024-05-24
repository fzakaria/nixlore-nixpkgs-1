From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Fri, 24 May 2024 05:38:43 +0000
Message-ID: <314186.rc1612807886@nixpkgs.nixlore.dev>
In-Reply-To: <314186.rc1612771253@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev> <314186.rc1612771253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#discussion_r1612807886
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomacs/package.nix b/pkgs/by-name/no/nomacs/package.nix
> @@ -8,6 +8,9 @@
>  , opencv4
>  , pkg-config
>  , stdenv
> +, config
> +, cudaSupport ? config.cudaSupport
> +, cudatoolkit

Done, I have switched to cudaPackages. Could you please check my PR again?
