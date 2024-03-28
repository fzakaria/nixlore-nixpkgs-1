From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Thu, 28 Mar 2024 05:49:37 +0000
Message-ID: <299578.rc1542347789@nixpkgs.nixlore.dev>
In-Reply-To: <299578.r1965217985@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.r1965217985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1542347789
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cuda-formatted.yml b/.github/workflows/check-cuda-formatted.yml
> @@ -0,0 +1,36 @@
> [...]
> +name: Check that CUDA files are formatted
> +
> +on:
> +  pull_request_target:
> +    paths:
> +      - pkgs/development/cuda-modules/**.nix
> +      - pkgs/test/cuda/**.nix
> +      - pkgs/top-level/cuda-packages.nix

```suggestion
  pull_request_target:
```

We can then run it for all PRs
