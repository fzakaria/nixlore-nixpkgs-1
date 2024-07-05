From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-firewall-tool: add nftables support
Date: Fri, 05 Jul 2024 13:58:08 +0000
Message-ID: <324615.c2210930282@nixpkgs.nixlore.dev>
In-Reply-To: <324615@nixpkgs.nixlore.dev>
References: <324615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324615#issuecomment-2210930282
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the nixos-firewall-tool should just be a single script that handles both iptables and nftables. I was thinking of checking `/etc/systemd/system/nftables.service` for existence to tell which one is in use.

What do you think? @clerie
