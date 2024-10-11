From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: make the EFI build mandatory, fix XSA 462 description
Date: Fri, 11 Oct 2024 16:46:15 +0000
Message-ID: <347810.rc1797206085@nixpkgs.nixlore.dev>
In-Reply-To: <347810.rc1796386676@nixpkgs.nixlore.dev>
References: <347810@nixpkgs.nixlore.dev> <347810.rc1796386676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347810#discussion_r1797206085
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -391,3 +391,13 @@ pkgs/by-name/lx/lxc*                    @adamcstephens
> [...]
> +/nixos/modules/virtualisation/xen*      @NixOS/xen-project
> +/pkgs/by-name/xe/xen/*                  @NixOS/xen-project
> +/pkgs/by-name/qe/qemu_xen/*             @NixOS/xen-project
> +/pkgs/by-name/xe/xen-guest-agent/*      @NixOS/xen-project
> +/pkgs/by-name/xt/xtf/*                  @NixOS/xen-project
> +/pkgs/build-support/xen/*               @NixOS/xen-project
> +/pkgs/development/ocaml-modules/xen*/*  @NixOS/xen-project
> +/pkgs/development/ocaml-modules/vchan/* @NixOS/xen-project

My reasoning was that OfBorg can't request teams for review; only individual people in said teams.

Removed.
