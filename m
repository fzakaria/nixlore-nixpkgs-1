From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: Fix upstream issue with shared memory backing file creation
Date: Tue, 04 Feb 2025 08:41:36 +0000
Message-ID: <378844.rc1940733397@nixpkgs.nixlore.dev>
In-Reply-To: <378844.patch.639263e26048@nixpkgs.nixlore.dev>
References: <378844@nixpkgs.nixlore.dev> <378844.patch.639263e26048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378844#discussion_r1940733397
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -47,6 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-vUGD/LxDR3wlR5m0Kd8abldsBC50otL4s31Tey/5gVc=";
>    };
>  
> +  # This patch can be removed with the next openmpi update (>5.0.6)

Also, the contents of the comment most people are used to is the link to the PR and optionally the issue. More importantly, after our discussion of whether to include the patch or not, it'd be nice to concisely justify the inclusion of it, and for that the link to the upstream issue will be more helpful then the link to the PR.
