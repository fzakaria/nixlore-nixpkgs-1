From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Fri, 24 May 2024 05:19:19 +0000
Message-ID: <314186.rc1612771253@nixpkgs.nixlore.dev>
In-Reply-To: <314186.patch.bfa1038277d0@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev> <314186.patch.bfa1038277d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#discussion_r1612771253
X-GitHub-Login: Cryolitia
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

https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1357295158

Avoid using cudatoolkit
