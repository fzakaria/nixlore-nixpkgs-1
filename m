From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytrafikverket: 0.3.8 -> 0.3.9.1
Date: Tue, 21 Nov 2023 02:06:09 +0000
Message-ID: <268815.c1820097983@nixpkgs.nixlore.dev>
In-Reply-To: <268815@nixpkgs.nixlore.dev>
References: <268815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268815#issuecomment-1820097983
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`async-timeout` seems to be no longer required.
https://github.com/gjohansson-ST/pytrafikverket/blob/40bff6672300384ec8d0e9a6e0449d396e8a7c2d/setup.py#L22
