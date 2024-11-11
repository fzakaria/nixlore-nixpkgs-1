From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Mon, 11 Nov 2024 16:51:31 +0000
Message-ID: <354969.rc1836958634@nixpkgs.nixlore.dev>
In-Reply-To: <354969.rc1836574635@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.rc1836574635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1836958634
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/cuda-path.patch b/pkgs/by-name/ol/ollama/cuda-path.patch
> @@ -0,0 +1,26 @@
> +diff --git a/llama/Makefile b/llama/Makefile

instead of patching we could perhaps add to a linkFarm like rocmClang has? giving it a CUDA_PATH that it could append the 11 & 12 to... though tbh, I feel ollama/llama shouldn't be appending to a path in a make file.
