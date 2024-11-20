From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: set up /etc/ipsec.secrets as required by the L2TP plugin
Date: Wed, 20 Nov 2024 18:49:52 +0000
Message-ID: <340325.c2489318111@nixpkgs.nixlore.dev>
In-Reply-To: <340325@nixpkgs.nixlore.dev>
References: <340325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340325#issuecomment-2489318111
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't enable libreswan with this change:

>        error: The option `environment.etc."ipsec.secrets".source' has conflicting definition values:
>       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix': <derivation etc-ipsec.secrets>
>       - In `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/networking/libreswan.nix': "/nix/store/gdbjj72hk5zdsf9ipxw6bf3fdvgppmj4-libreswan-5.1/etc/ipsec.secrets"
>       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
