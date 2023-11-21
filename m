From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 13:36:42 +0000
Message-ID: <268746.rc1400611503@nixpkgs.nixlore.dev>
In-Reply-To: <268746.patch.395b7cc35b0f@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.patch.395b7cc35b0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1400611503
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -589,6 +589,9 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  - `python3.pkgs.flitBuildHook` has been removed. Use `flit-core` and `format = "pyproject"` instead.
>  
> +-  Now `magma` defaults to `magma-hip` instead of `magma-cuda`. It also
> +   respects the `config.cudaSupport` and `config.rocmSupport` options.

@mweinelt does this ad work?
