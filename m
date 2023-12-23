From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: Add documentation
Date: Sat, 23 Dec 2023 19:25:25 +0000
Message-ID: <275902.rc1435685121@nixpkgs.nixlore.dev>
In-Reply-To: <275902.patch.da61f0320fc5@nixpkgs.nixlore.dev>
References: <275902@nixpkgs.nixlore.dev> <275902.patch.da61f0320fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275902#discussion_r1435685121
X-GitHub-Login: symphorien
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

you only explain 2 or 3 out of many options, can you either add more comments or reduce the example to the strict minimum?
Just to name one: I have no idea what bogus-priv is, and this name is just weird.
