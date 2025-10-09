From: "lesliek-dev" <lesliek-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connect Monero wallet with Trezor safe 3
Date: Thu, 09 Oct 2025 05:13:06 +0000
Message-ID: <313470.c3384164045@nixpkgs.nixlore.dev>
In-Reply-To: <313470@nixpkgs.nixlore.dev>
References: <313470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313470#issuecomment-3384164045
X-GitHub-Login: lesliek-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So just a quick update I narrowed the problem down to trezord and found that stopping the service allows the wallet to communicate with the trezor. So if anyone else has this problem just stop the service with `sudo systemctl stop trezord.service` and restart it when you are done with the wallet.
