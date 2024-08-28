From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:22:13 +0000
Message-ID: <335631.rc1735305685@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.7e25c525fe8a@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.7e25c525fe8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735305685
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
> @@ -274,26 +272,26 @@ in
>              set -x
>              ! /run/current-system/systemd/bin/systemctl is-enabled --quiet nm-cloud-setup.service
>            '')
> -          "-${pkgs.kmod}/bin/modprobe br_netfilter"
> +          "-${pkgs.kmod}/bin/modprobe br_netlib.filter"

revert
