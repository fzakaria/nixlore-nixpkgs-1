From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/common/x11.nix: Fix IceWM theme
Date: Sun, 18 May 2025 06:09:06 +0000
Message-ID: <406765.rc2094394074@nixpkgs.nixlore.dev>
In-Reply-To: <406765.patch.f66c4ad65f0c@nixpkgs.nixlore.dev>
References: <406765@nixpkgs.nixlore.dev> <406765.patch.f66c4ad65f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406765#discussion_r2094394074
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
> @@ -1,4 +1,4 @@
> -{ lib, ... }:
> +{ lib, pkgs, ... }:

That's probably no longer needed.
