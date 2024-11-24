From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] fwupd: 1.9.25 -> 2.0.1
Date: Sun, 24 Nov 2024 13:59:18 +0000
Message-ID: <358659.c2496018006@nixpkgs.nixlore.dev>
In-Reply-To: <358659@nixpkgs.nixlore.dev>
References: <358659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358659#issuecomment-2496018006
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh I would consider this as breaking change? (Pantheon fixes are not in 24.11 and it will [block](https://hydra.nixos.org/job/nixos/release-24.11/tested#tabs-constituents) the channel, cc @RossComputerGuy)

Right, I didn't think of this, we should've run a nixpkgs-review on this which would've shown that.

@JohnRTitor would you mind reverting this? I'm on mobile and won't have access to my laptop for another day of two, so I can't do it myself.
