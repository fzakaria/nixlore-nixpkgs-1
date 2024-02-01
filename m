From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: remove default systemd dependencies
Date: Thu, 01 Feb 2024 11:32:35 +0000
Message-ID: <284627.c1921117613@nixpkgs.nixlore.dev>
In-Reply-To: <284627@nixpkgs.nixlore.dev>
References: <284627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284627#issuecomment-1921117613
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think that adapting `firewall.service` accordingly makes sense but could we make that a dedicated PR? Merging this PR now would allow us to resolve the dependency issue and to test the additional ordering dependency with `nftables.service` first.

@ofborg test firewall-nftables nat.nftables.firewall nat.nftables.standalone
