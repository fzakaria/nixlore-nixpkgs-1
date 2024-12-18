From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: expose RapidCommit in DHCPv4 network unit section
Date: Wed, 18 Dec 2024 05:22:52 +0000
Message-ID: <366038.rc1889633128@nixpkgs.nixlore.dev>
In-Reply-To: <366038.patch.6c324710e391@nixpkgs.nixlore.dev>
References: <366038@nixpkgs.nixlore.dev> <366038.patch.6c324710e391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366038#discussion_r1889633128
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -877,6 +877,7 @@ let
>            "IAID"
>            "RequestBroadcast"
>            "RouteMetric"
> +          "RapidCommit"

[Docs](https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#RapidCommit=) (for anyone coming on this PR later, no need to update the PR for this.)
