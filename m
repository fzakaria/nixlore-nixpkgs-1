From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podman: use nftables as firewall driver when enabled
Date: Tue, 17 Dec 2024 19:51:56 +0000
Message-ID: <365847.rc1889130801@nixpkgs.nixlore.dev>
In-Reply-To: <365847.patch.57f735a19b2a@nixpkgs.nixlore.dev>
References: <365847@nixpkgs.nixlore.dev> <365847.patch.57f735a19b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365847#discussion_r1889130801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
> @@ -46,6 +47,7 @@ let
>        util-linux
>        iptables
>        iproute2
> +      nftables

Shouldn't we add this via extraPackages in the podman module based on if nft for the firewall ist used?
