From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: expose RapidCommit in DHCPv4 network unit section
Date: Wed, 18 Dec 2024 04:38:48 +0000
Message-ID: <366038.rc1889603363@nixpkgs.nixlore.dev>
In-Reply-To: <366038.patch.6c324710e391@nixpkgs.nixlore.dev>
References: <366038@nixpkgs.nixlore.dev> <366038.patch.6c324710e391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366038#discussion_r1889603363
X-GitHub-Login: philiptaron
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

Accidental doubling here.
