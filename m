From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Sat, 30 Mar 2024 10:07:08 +0000
Message-ID: <299578.rc1545265182@nixpkgs.nixlore.dev>
In-Reply-To: <299578.rc1542522082@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.rc1542522082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1545265182
X-GitHub-Login: dasJ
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

I was told the same when I wrote the nix-parse workflow, and I didn't want to interact with GH actions either… anyway, this is the solution I was hinted to: https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/nix-parse.yml
