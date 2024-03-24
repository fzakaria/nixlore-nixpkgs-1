From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix blasSupport
Date: Sun, 24 Mar 2024 15:22:09 +0000
Message-ID: <298567.rc1536841958@nixpkgs.nixlore.dev>
In-Reply-To: <298567.rc1536833584@nixpkgs.nixlore.dev>
References: <298567@nixpkgs.nixlore.dev> <298567.rc1536833584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298567#discussion_r1536841958
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -16,6 +16,8 @@
>  , clblast
>  
>  , blasSupport ? builtins.all (x: !x) [ cudaSupport metalSupport openclSupport rocmSupport vulkanSupport ]
> +, openblas

I added a second commit to switch from openblas to blas.
