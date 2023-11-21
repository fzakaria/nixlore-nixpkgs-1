From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 12:42:49 +0000
Message-ID: <268746.rc1400545828@nixpkgs.nixlore.dev>
In-Reply-To: <268746.rc1400543884@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.rc1400543884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1400545828
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -589,6 +589,8 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  - `python3.pkgs.flitBuildHook` has been removed. Use `flit-core` and `format = "pyproject"` instead.
>  
> +- `magma` now defaults to `magma-hip` instead of `magma-cuda`

While you're at it, we should advertise ``nixpkgs.config.rocmSupport`` as well.
Only way to even know it exists currently is if you're looking at the ``nixpkgs`` code.
