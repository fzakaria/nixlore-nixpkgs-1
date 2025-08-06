From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add support nftables backend
Date: Wed, 06 Aug 2025 18:34:03 +0000
Message-ID: <424422.c3161182750@nixpkgs.nixlore.dev>
In-Reply-To: <424422@nixpkgs.nixlore.dev>
References: <424422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424422#issuecomment-3161182750
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch works, although I'm not sure why...

There may be some error in detecting the current firewall in libvirt.



> it still doesn't work with `networking.nftables.enable = true;`

I checked, it works for me, but I disable the iptables firewall.
