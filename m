From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:35:07 +0000
Message-ID: <307068.rc1676901260@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.d4a80b6d0c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676901260
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2835,6 +2843,7 @@ let
>          "systemd-networkd-wait-online.service"
>          "systemd-networkd.service"
>          "systemd-networkd.socket"
> +        "systemd-networkd-persistent-storage.service"

[networkctl](https://www.freedesktop.org/software/systemd/man/latest/networkctl.html#%0A%20%20%20%20%20%20%20%20%20%20persistent-storage%0A%20%20%20%20%20%20%20%20%20%20BOOL%0A%20%20%20%20%20%20%20%20) has the slim documents. Source is https://raw.githubusercontent.com/systemd/systemd/main/units/systemd-networkd-persistent-storage.service.
