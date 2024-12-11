From: "Nishimara" <Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zapret: Cannot build with nftables-enabled firewall
Date: Wed, 11 Dec 2024 16:29:20 +0000
Message-ID: <364243.c2536485364@nixpkgs.nixlore.dev>
In-Reply-To: <364243@nixpkgs.nixlore.dev>
References: <364243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364243#issuecomment-2536485364
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current service providing firewall configuration only for iptables. If you wish to use nftables you need to set `services.zapret.configureFirewall` to false and do manual configuration of firewall, as of [this assertion](https://github.com/NixOS/nixpkgs/blob/0f7848bc2522ca9c9babb18644b15467efcf185f/nixos/modules/services/networking/zapret.nix#L158). I will look into support of nftables, but it will be way faster if you make a PR yourself.
