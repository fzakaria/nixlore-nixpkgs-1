From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Sat, 30 Mar 2024 01:02:23 +0000
Message-ID: <299578.rc1544988567@nixpkgs.nixlore.dev>
In-Reply-To: <299578.rc1542522082@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.rc1542522082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1544988567
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cuda-formatted.yml b/.github/workflows/check-cuda-formatted.yml
> @@ -0,0 +1,36 @@
> [...]
> +            --pure \
> +            --packages nixfmt-rfc-style \
> +            --run \
> +              'nixfmt \
> +                --check \
> +                pkgs/development/cuda-modules \
> +                pkgs/test/cuda \
> +                pkgs/top-level/cuda-packages.nix'

That would be neat, but I don't want to dig too far into the GitHub actions stuff. I firmly believe there should be a community-maintained GitHub action which implements that requirement -- it's super common to only want to run against stuff that has changed! I don't know I've seen that done outside pre-commit hooks, but I haven't look too closely.
