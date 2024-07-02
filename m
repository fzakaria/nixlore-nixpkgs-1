From: "zalphoid" <zalphoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: WakeOnLan dependency on systemd.network is not clear to users
Date: Tue, 02 Jul 2024 09:56:53 +0000
Message-ID: <323956.c2202603980@nixpkgs.nixlore.dev>
In-Reply-To: <323956@nixpkgs.nixlore.dev>
References: <323956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323956#issuecomment-2202603980
X-GitHub-Login: zalphoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WOL isn't working on my system and I don't have `systemd-networkd` enabled.

If not `systemd-networkd` what else reads [`/etc/systemd/network/40-eth0.link`](https://github.com/NixOS/nixpkgs/blob/a781ff33ae258bbcfd4ed6e673860c3e923bf2cc/nixos/modules/tasks/network-interfaces.nix#L1438-L1445)?
