From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages_12: 12.4 -> 12.8
Date: Tue, 25 Mar 2025 16:01:04 +0000
Message-ID: <390885.rc2012438626@nixpkgs.nixlore.dev>
In-Reply-To: <390885.rc2012428204@nixpkgs.nixlore.dev>
References: <390885@nixpkgs.nixlore.dev> <390885.rc2012428204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390885#discussion_r2012438626
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/gpus.nix b/pkgs/development/cuda-modules/gpus.nix
> @@ -193,33 +196,35 @@
> [...]
> +    {
> +      # NVIDIA B100 Accelerated
> +      archName = "Blackwell";
> +      computeCapability = "10.0a";
> +      isJetson = false;
> +      minCudaVersion = "12.8";
> +      dontDefaultAfter = null;
> +      maxCudaVersion = null;

So you are suggesting setting let's say `dontDefaultAfter = "12.0"` with a comment?
