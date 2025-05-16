From: "jelemux" <jelemux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd.network.netdevs.<name>.wireguardPeers: `PublicKeyFile` not working
Date: Fri, 16 May 2025 21:58:50 +0000
Message-ID: <407735.c2887744461@nixpkgs.nixlore.dev>
In-Reply-To: <407735@nixpkgs.nixlore.dev>
References: <407735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407735#issuecomment-2887744461
X-GitHub-Login: jelemux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `nixos-rebuild switch --flake .\#myhost --target-host root@myhost` from another, newer system, which does in fact have systemd 257. Maybe that's the problem?

Thanks for letting me know, that I cannot use it, though.
