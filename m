From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mesa: reword expression
Date: Mon, 26 Feb 2024 06:07:20 +0000
Message-ID: <286071.rc1502080599@nixpkgs.nixlore.dev>
In-Reply-To: <286071.patch.ffe2d2fe9db0@nixpkgs.nixlore.dev>
References: <286071@nixpkgs.nixlore.dev> <286071.patch.ffe2d2fe9db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286071#discussion_r1502080599
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -1,16 +1,48 @@
> [...]
> +, xorg
> +, zstd
> +
>  , galliumDrivers ?
>    if stdenv.isLinux then
>      [
>        "d3d12" # WSL emulated GPU (aka Dozen)
> -      "kmsro" # special "render only" driver for GPUs without a display controller

I think this got lost in the rebase?
