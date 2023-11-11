From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix redirected and broken URLs
Date: Sat, 11 Nov 2023 09:49:17 +0000
Message-ID: <264442.rc1390190215@nixpkgs.nixlore.dev>
In-Reply-To: <264442.rc1390037102@nixpkgs.nixlore.dev>
References: <264442@nixpkgs.nixlore.dev> <264442.rc1390037102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264442#discussion_r1390190215
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -186,7 +186,7 @@ let
>    defaultFirewallRules = {
>      # udp 1900 port needs to be opened for SSDP (not configurable within
>      # mediatomb/gerbera) cf.
> -    # http://docs.gerbera.io/en/latest/run.html?highlight=udp%20port#network-setup
> +    # https://docs.gerbera.io/en/latest/run.html#network-setup

Fixed, thanks for the review
