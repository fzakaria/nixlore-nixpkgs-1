From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ledger-autosync: fix build with Python 3.12 and don't propagate ledger and hledger
Date: Mon, 12 Aug 2024 18:59:25 +0000
Message-ID: <334202.c2284710197@nixpkgs.nixlore.dev>
In-Reply-To: <334202@nixpkgs.nixlore.dev>
References: <334202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334202#issuecomment-2284710197
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, should have read more closely…

Seems reasonable (albeit unfortunate) to me, but since upstream uses pytest, can we at least drop the nose use here?

Edit: Ah, you’re ahead of me!
