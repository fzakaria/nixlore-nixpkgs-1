From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add support nftables backend
Date: Sat, 12 Jul 2025 17:58:51 +0000
Message-ID: <424422.c3065915549@nixpkgs.nixlore.dev>
In-Reply-To: <424422@nixpkgs.nixlore.dev>
References: <424422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424422#issuecomment-3065915549
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the exact implementation principle, but without this change, nftables rules were not created automatically for me.
Found only this option in `meson_options.txt`:
```
  option('firewall_backend_priority', type: 'array', choices: ['nftables', 'iptables'], value: [], description: 'order in which to try firewall backends')
```
