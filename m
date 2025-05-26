From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.6.0 -> 4.8.7.2
Date: Mon, 26 May 2025 20:45:18 +0000
Message-ID: <409251.c2910605433@nixpkgs.nixlore.dev>
In-Reply-To: <409251@nixpkgs.nixlore.dev>
References: <409251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409251#issuecomment-2910605433
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, as I see, AmneziaVPN.service is installed into `$out/lib/systemd/system` but is not registered by systemd:
> 
> ```
> $ systemctl list-unit-files | grep -i amnezia | wc -l
> 0
> ```
> 
> So I have to start it (version amnezia-vpn-4.8.6.0) by interactively running a binary.
> 
> May we do a quick fix for this, or am I doing something wrong? I am not quite fluent with nixpkgs build system, but I can try to research how to make it working.

You should use the [nixos option](https://search.nixos.org/options?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=amnezia-vpn) to enable this package if you are on the NixOS.

If you use generic linux, then idk, it is not possible to use nixos modules on ubuntu/fedora/etc
