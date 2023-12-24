From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: Add documentation
Date: Sun, 24 Dec 2023 01:13:23 +0000
Message-ID: <275902.rc1435747976@nixpkgs.nixlore.dev>
In-Reply-To: <275902.rc1435685121@nixpkgs.nixlore.dev>
References: <275902@nixpkgs.nixlore.dev> <275902.rc1435685121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275902#discussion_r1435747976
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.md b/nixos/modules/services/networking/dnsmasq.md
> @@ -0,0 +1,62 @@
> [...]
> +The following example assumes that
> +
> +- you have disabled your router's integrated DHCP server, if it has one
> +- your router's address is set in  [](#opt-networking.defaultGateway.address)
> +- your system's Ethernet interface is `eth0`
> +- you have configured the address(es) to forward DNS queries in [](#opt-networking.nameservers)
> +
> +```nix

Added more comments, mostly from the man page. All of these seem to be recommended, at least by the Pi-hole project. The more obscure ones are for preventing undesirable requests being sent to upstream DNS nameservers
