From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 09:22:10 +0000
Message-ID: <296461.rc1562290490@nixpkgs.nixlore.dev>
In-Reply-To: <296461.r1996297091@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.r1996297091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562290490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -391,6 +391,11 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - The `erlang-ls` package no longer ships the `els_dap` binary as of v0.51.0.
>  
> +- The `conda` package has been updated to 24.1.2 and is now built from source. This package no longer relies on entering a shell to install miniconda. Running `conda init` is still required.
> +  By default, conda environments will be installed in `~/.conda/envs` and conda packages will be cached in `~/.conda/pkgs`
> +  This can be overriden at build time by modifying the `defaultEnvPath` and `defaultPkgPath` attributes respectively.
> +  This can be overriden at run time by setting the `CONDA_ENVS_PATH` and `CONDA_PKGS_DIRS` environment variables.

```suggestion
  This can be overriden at build time by modifying the `defaultEnvPath` and `defaultPkgPath` attributes respectively or at run time by setting the `CONDA_ENVS_PATH` and `CONDA_PKGS_DIRS` environment variables.
```
