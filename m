From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: CUDA reformat with `nixfmt-rfc-style`
Date: Thu, 28 Mar 2024 08:39:29 +0000
Message-ID: <299578.rc1542517588@nixpkgs.nixlore.dev>
In-Reply-To: <299578.rc1542347789@nixpkgs.nixlore.dev>
References: <299578@nixpkgs.nixlore.dev> <299578.rc1542347789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299578#discussion_r1542517588
X-GitHub-Login: SomeoneSerge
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

Do we want to run the check for all PRs at this point? Maybe we maintain (in the workflow definition) a list of subsystems that explicitly opt-in into enforcing the experimental style
