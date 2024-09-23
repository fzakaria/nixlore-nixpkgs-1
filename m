From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: misc cleanups; fix CUDA build
Date: Mon, 23 Sep 2024 19:41:56 +0000
Message-ID: <339619.rc1771983664@nixpkgs.nixlore.dev>
In-Reply-To: <339619.rc1767820073@nixpkgs.nixlore.dev>
References: <339619@nixpkgs.nixlore.dev> <339619.rc1767820073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339619#discussion_r1771983664
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -81,6 +83,45 @@ let
> [...]
> +    tests =
> +      let
> +        bools = [
> +          true
> +          false
> +        ];
> +        configs = attrsets.genAttrs [
> +          "openCVFirst"

Skipping for now; it'll likely be changed in the future so I think it's fine.
