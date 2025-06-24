From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: init at 1.7.2.post1
Date: Tue, 24 Jun 2025 23:58:10 +0000
Message-ID: <412838.rc2165158242@nixpkgs.nixlore.dev>
In-Reply-To: <412838.rc2165157564@nixpkgs.nixlore.dev>
References: <412838@nixpkgs.nixlore.dev> <412838.rc2165157564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412838#discussion_r2165158242
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -0,0 +1,251 @@
> [...]
> +            url = "https://developer.download.nvidia.cn/compute/mathdx/License.txt";
> +          }
> +        )
> +
> +        # Some of the libmathdx routines were written by or derived
> +        # from code written by Meta Platforms, Inc. and affiliates and
> +        # are subject to the BSD License.
> +        bsd

https://github.com/NixOS/nixpkgs/pull/419722
