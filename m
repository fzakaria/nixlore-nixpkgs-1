From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [24.05] python311Packages.jupyterlab: 4.2.0 -> 4.2.5
Date: Sun, 15 Sep 2024 15:35:20 +0000
Message-ID: <342053.c2351644837@nixpkgs.nixlore.dev>
In-Reply-To: <342053@nixpkgs.nixlore.dev>
References: <342053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342053#issuecomment-2351644837
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ..but I'm guessing we don't actually build our own assets for this package anyway?

Unfortunately, we can't handle the yarn berry lockfile in nixpkgs, and we can't build it from the source. (https://github.com/NixOS/nixpkgs/issues/254369)
It would also be difficult to patch transpiled javascript.😢
