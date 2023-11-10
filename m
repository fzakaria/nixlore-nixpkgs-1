From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix redirected and broken URLs
Date: Fri, 10 Nov 2023 23:46:59 +0000
Message-ID: <264442.rc1390037102@nixpkgs.nixlore.dev>
In-Reply-To: <264442.patch.e30f48be9482@nixpkgs.nixlore.dev>
References: <264442@nixpkgs.nixlore.dev> <264442.patch.e30f48be9482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264442#discussion_r1390037102
X-GitHub-Login: pbsds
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

This one strips highlighting
