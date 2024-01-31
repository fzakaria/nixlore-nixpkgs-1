From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: new Nvidia beta driver 550.40.07
Date: Wed, 31 Jan 2024 06:17:41 +0000
Message-ID: <285112.c1918457577@nixpkgs.nixlore.dev>
In-Reply-To: <285112@nixpkgs.nixlore.dev>
References: <285112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285112#issuecomment-1918457577
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Its already been packaged. Pass `hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta` in your `configuration.nix`. See [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/nvidia-x11/default.nix) and [here](https://nixos.wiki/wiki/Nvidia) for the available driver packages. In the future, if you happen to have a burning need for an Nvidia driver that has not yet been packaged, you can also pass a fixed output derivation containing the desired package of your choosing to `hardware.nvidia.package`.

 I have that in my config but I'm still stuck on 545.29.06
