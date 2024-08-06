From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: add NFTSet related options
Date: Tue, 06 Aug 2024 18:10:47 +0000
Message-ID: <332777.rc1705934192@nixpkgs.nixlore.dev>
In-Reply-To: <332777.patch.c5cd3c2bc399@nixpkgs.nixlore.dev>
References: <332777@nixpkgs.nixlore.dev> <332777.patch.c5cd3c2bc399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332777#discussion_r1705934192
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -737,6 +737,7 @@ let
>            "ManageTemporaryAddress"
>            "AddPrefixRoute"
>            "AutoJoin"
> +          "NFTSet"

Address documentation: https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#NFTSet=source:family:table:set

Do you think you need a validator? One seems possible given the documentation above.
