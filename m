From: "jiricmi" <jiricmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connect Monero wallet with Trezor safe 3
Date: Sun, 02 Aug 2026 17:09:24 +0000
Message-ID: <313470.c5159444758@nixpkgs.nixlore.dev>
In-Reply-To: <313470@nixpkgs.nixlore.dev>
References: <313470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313470#issuecomment-5159444758
X-GitHub-Login: jiricmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So just a quick update I narrowed the problem down to trezord and found that stopping the service allows the wallet to communicate with the trezor. So if anyone else has this problem just stop the service with `sudo systemctl stop trezord.service` and restart it when you are done with the wallet.

Yes, this will solving the issue. But i wonder... why.
