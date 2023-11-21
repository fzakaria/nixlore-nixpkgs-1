From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 12:52:40 +0000
Message-ID: <268746.rc1400556968@nixpkgs.nixlore.dev>
In-Reply-To: <268746.rc1400543884@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev> <268746.rc1400543884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#discussion_r1400556968
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -589,6 +589,8 @@ The module update takes care of the new config syntax and the data itself (user
>  
>  - `python3.pkgs.flitBuildHook` has been removed. Use `flit-core` and `format = "pyproject"` instead.
>  
> +- `magma` now defaults to `magma-hip` instead of `magma-cuda`

Yeah, I was wondering if we wanted to keep it on the DL, because a refactor of the options was planned and already pretty concrete.

Arguably its usefulness is somewhat limited right now, at least from my experiments on gfx1010 (RX5700).
