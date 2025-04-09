From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podman: use nftables as firewall driver when enabled
Date: Wed, 09 Apr 2025 12:20:16 +0000
Message-ID: <365847.rc2035248486@nixpkgs.nixlore.dev>
In-Reply-To: <365847.rc1889130801@nixpkgs.nixlore.dev>
References: <365847@nixpkgs.nixlore.dev> <365847.rc1889130801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365847#discussion_r2035248486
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

I think we should probably also move iptables to there to not have unnecessary tools in the closure.
