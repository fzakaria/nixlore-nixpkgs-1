From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-networkd: add PREF64 related options
Date: Mon, 10 Jun 2024 02:09:01 +0000
Message-ID: <318604.rc1632496080@nixpkgs.nixlore.dev>
In-Reply-To: <318604.patch.b867cc215f2d@nixpkgs.nixlore.dev>
References: <318604@nixpkgs.nixlore.dev> <318604.patch.b867cc215f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318604#discussion_r1632496080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -2013,6 +2023,16 @@ let
>        '';
>      };
>  
> +    ipv6PREF64Prefixes = mkOption {
> +      default = [];
> +      example = [ { Prefix = "64:ffb9::/96"; } ];

ff9b, not ffb9
