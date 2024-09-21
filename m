From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/obs-studio: optionally enable v4l2loopback
Date: Sat, 21 Sep 2024 22:13:12 +0000
Message-ID: <312112.rc1769663519@nixpkgs.nixlore.dev>
In-Reply-To: <312112.patch.58965afbe3d5@nixpkgs.nixlore.dev>
References: <312112@nixpkgs.nixlore.dev> <312112.patch.58965afbe3d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312112#discussion_r1769663519
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -260,6 +260,8 @@
>    ./programs/oblogout.nix
>    ./programs/oddjobd.nix
>    ./programs/openvpn3.nix
> +  ./programs/obs-studio.nix
> +  ./programs/pantheon-tweaks.nix

What is that `pantheon-tweaks` ?
