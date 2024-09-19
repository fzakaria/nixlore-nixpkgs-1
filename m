From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Thu, 19 Sep 2024 20:35:36 +0000
Message-ID: <339619.rc1767559978@nixpkgs.nixlore.dev>
In-Reply-To: <339619.rc1764232752@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.rc1764232752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1767559978
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -81,6 +81,61 @@ let
>      nccl = final.callPackage ../development/cuda-modules/nccl { };
>      nccl-tests = final.callPackage ../development/cuda-modules/nccl-tests { };
>  
> +    tests = {

It is! Refactored in the latest.
