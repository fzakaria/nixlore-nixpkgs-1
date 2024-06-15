From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sat, 15 Jun 2024 08:03:26 +0000
Message-ID: <319865.rc1640878457@nixpkgs.nixlore.dev>
In-Reply-To: <319865.patch.c508cc5bedbf@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev> <319865.patch.c508cc5bedbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#discussion_r1640878457
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -207,6 +207,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - [xdg-terminal-exec](https://github.com/Vladimir-csp/xdg-terminal-exec), the proposed Default Terminal Execution Specification.
>  
> +- [AMDGPU](https://www.amd.com/en/support/linux-drivers), AMD's open source driver for Radeon cards, is now available to be configured as `hardware.amdgpu` option.

Wording nitpicks: `amdgpu` is not really _AMD's_ driver, it's the community driver, as opposed to AMD's internal AMDGPU-PRO stack. Also, the wording is awkward here, and almost none of the options actually configure `amdgpu` itself. Maybe just something like "Convenience options for AMD GPU drivers have been added under `hardware.amdgpu`"?
