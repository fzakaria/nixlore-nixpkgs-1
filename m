From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/intel-gpu-tools: init basic security wrapper
Date: Sat, 04 May 2024 23:12:37 +0000
Message-ID: <309052.rc1590177626@nixpkgs.nixlore.dev>
In-Reply-To: <309052.rc1590161362@nixpkgs.nixlore.dev>
References: <309052@nixpkgs.nixlore.dev> <309052.rc1590161362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309052#discussion_r1590177626
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/gpu/intel-gpu-tools.nix b/nixos/modules/hardware/gpu/intel-gpu-tools.nix
> @@ -0,0 +1,27 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

This is something I've always been pretty ensure about. It's discouraged in general, but like the common use of `with lib` for `meta`, almost all (~80%) nixos modules follow this pattern and it seems more out of place to not do this.

I'm ok with changing this though!
