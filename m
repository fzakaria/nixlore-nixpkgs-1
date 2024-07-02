From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: WakeOnLan dependency on systemd.network is not clear to users
Date: Tue, 02 Jul 2024 08:06:23 +0000
Message-ID: <323956.c2202254328@nixpkgs.nixlore.dev>
In-Reply-To: <323956@nixpkgs.nixlore.dev>
References: <323956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323956#issuecomment-2202254328
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `networking.interfaces.<name>.wakeOnLan` requires `systemd-networkd`

What makes you believe that?

https://github.com/NixOS/nixpkgs/blob/6afb255d976f85f3359e4929abd6f5149c323a02/nixos/modules/tasks/network-interfaces.nix#L1437-L1445
