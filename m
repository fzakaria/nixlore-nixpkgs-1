From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connect Monero wallet with Trezor safe 3
Date: Wed, 22 May 2024 14:47:04 +0000
Message-ID: <313470.c2124992212@nixpkgs.nixlore.dev>
In-Reply-To: <313470@nixpkgs.nixlore.dev>
References: <313470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313470#issuecomment-2124992212
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Not sure if this is coming from Monero itself, or gui wallet code, but recently I had to do this: https://github.com/NixOS/nixpkgs/commit/45f06b5037f25c239ab3173dc8afc2eb8b260de3
Perhaps same thing is now required in monero-gui?~ nah, monero-gui derivation already uses python3

Can you check if `/home/jiricmi/.cache/monero-project/monero-core/monero-wallet-gui.log` differs from stdout/err?

btw. could you try using feather? I tested it with Ledger, but it would be awesome if you could confirm if it works with Trezor :)
