From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-networkd: add PREF64 related options
Date: Wed, 12 Jun 2024 05:08:50 +0000
Message-ID: <318604.rc1635822640@nixpkgs.nixlore.dev>
In-Reply-To: <318604.rc1634330722@nixpkgs.nixlore.dev>
References: <318604@nixpkgs.nixlore.dev> <318604.rc1634330722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318604#discussion_r1635822640
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/clatd.nix b/nixos/tests/clatd.nix
> @@ -102,6 +103,37 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
> +        ipv6PREF64Prefixes = [ { Prefix = "64:ff9b::/96"; } ];
> +        ipv6SendRAConfig = {
> +          EmitDNS = true;
> +          DNS = "_link_local";
> +        };
> +      };
> +
> +      services.resolved.extraConfig = ''

Ok yeah, fair points. I guess we can generally follow this as a tracking issue. Thanks for the digging!
