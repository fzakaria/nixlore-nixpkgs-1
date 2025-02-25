From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixos/iosched: init module
Date: Tue, 25 Feb 2025 13:24:12 +0000
Message-ID: <385016.rc1969778715@nixpkgs.nixlore.dev>
In-Reply-To: <385016.patch.ea9de484ed6b@nixpkgs.nixlore.dev>
References: <385016@nixpkgs.nixlore.dev> <385016.patch.ea9de484ed6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385016#discussion_r1969778715
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -72,6 +72,8 @@
>    ./hardware/hackrf.nix
>    ./hardware/i2c.nix
>    ./hardware/infiniband.nix
> +  ./hardware/inputmodule.nix
> +  ./hardware/iosched.nix

Huh, why did the backport action add inputmodule? This was not in the original diff!

cc CI maintainers @Mic92 @zowoq @infinisil
