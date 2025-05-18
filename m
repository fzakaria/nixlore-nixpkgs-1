From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/common/x11.nix: Fix IceWM theme
Date: Sun, 18 May 2025 08:58:33 +0000
Message-ID: <406765.rc2094440504@nixpkgs.nixlore.dev>
In-Reply-To: <406765.rc2094394074@nixpkgs.nixlore.dev>
References: <406765@nixpkgs.nixlore.dev> <406765.rc2094394074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406765#discussion_r2094440504
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
> @@ -1,4 +1,4 @@
> -{ lib, ... }:
> +{ lib, pkgs, ... }:

Ah, of course.
