From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Sat, 22 Feb 2025 13:42:30 +0000
Message-ID: <383973.rc1966518254@nixpkgs.nixlore.dev>
In-Reply-To: <383973.patch.131cf6579d08@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev> <383973.patch.131cf6579d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#discussion_r1966518254
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -131,8 +131,8 @@ in
>          ]
>        );
>        description = ''
> -        Controls Link-Local Multicast Name Resolution (LLMNR) support
> -        (RFC 4795) on the local host.
> +        Controls support for Link-Local Multicast Name Resolution
> +        (LLMNR, RFC 4795) on the local host.

I'd drop “on the local host,” since this is true of any NixOS option.
