From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: Init at unstable-2023-10-31
Date: Fri, 22 Dec 2023 21:25:49 +0000
Message-ID: <264517.rc1435352952@nixpkgs.nixlore.dev>
In-Reply-To: <264517.patch.36cb7ec2ce77@nixpkgs.nixlore.dev>
References: <264517@nixpkgs.nixlore.dev> <264517.patch.36cb7ec2ce77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264517#discussion_r1435352952
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/niri/default.nix b/pkgs/applications/window-managers/niri/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, seatd
> +, udev
> +, wayland
> +, libinput
> +, mesa
> +}:
> +
> +rustPlatform.buildRustPackage rec {

`rec` here could be removed.
