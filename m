From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simpful: unbreak
Date: Sat, 04 Nov 2023 02:43:00 +0000
Message-ID: <265012.c1793312899@nixpkgs.nixlore.dev>
In-Reply-To: <265012@nixpkgs.nixlore.dev>
References: <265012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265012#issuecomment-1793312899
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

😞
I think we need to mark it as broken on darwin...
```
============================= test session starts ==============================
platform darwin -- Python 3.10.13, pytest-7.4.2, pluggy-1.2.0
rootdir: /private/tmp/nix-build-python3.10-simpful-2.11.0.drv-0/source
collected 7 items                                                              

tests/test_examples.py .....Fatal Python error: Aborted

Current thread 0x000000020be83a80 (most recent call first):
```
