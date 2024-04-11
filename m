From: "1nv0k32" <1nv0k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Thu, 11 Apr 2024 13:07:31 +0000
Message-ID: <288162.rc1560996471@nixpkgs.nixlore.dev>
In-Reply-To: <288162.rc1530439521@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev> <288162.rc1530439521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#discussion_r1560996471
X-GitHub-Login: 1nv0k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kubeswitch.nix b/nixos/modules/programs/kubeswitch.nix
> @@ -0,0 +1,54 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

@itzwam Can you elaborate more please? Or a suggestion for a change?
Thanks in advance :D
