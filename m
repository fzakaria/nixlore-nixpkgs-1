From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Sat, 28 Dec 2024 19:51:51 +0000
Message-ID: <353086.c2564417734@nixpkgs.nixlore.dev>
In-Reply-To: <353086@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#issuecomment-2564417734
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium 
From my point of view, the pull request is ready for merge even though unfortunately some tests are missing:
- for pysqlcipher3: as @phaer said it's complicated. Sorry, I only understand it rudimentarily
- for signal-export: the only test that the repo provides is outdated and broken, as I noted [here](https://github.com/carderne/signal-export/issues/150). Therefore it is not included. I tried it out with a current signal-desktop nixos installation on KDE and I hope that @carderne (Maintainer of signal-export) tried it out with Gnome.

I cannot build and try out on Darwin. There is platform dependent code that I did not touch during the last commits. It would be nice if someone tried but I hope this PR can be merged without it.

Thanks to T@b12f for help with figuring out details about building and testing.
