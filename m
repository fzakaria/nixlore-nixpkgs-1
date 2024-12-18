From: "lattwood" <lattwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: expose RapidCommit in DHCPv4 network unit section
Date: Wed, 18 Dec 2024 05:04:23 +0000
Message-ID: <366038.rc1889620865@nixpkgs.nixlore.dev>
In-Reply-To: <366038.rc1889603363@nixpkgs.nixlore.dev>
References: <366038@nixpkgs.nixlore.dev> <366038.rc1889603363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366038#discussion_r1889620865
X-GitHub-Login: lattwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -876,7 +876,9 @@ let
>            "DUIDRawData"
>            "IAID"
>            "RequestBroadcast"
> +          "RapidCommit"
>            "RouteMetric"
> +          "RapidCommit"

Amended original commit with removal.
