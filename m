From: "hodlinator" <hodlinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 27.1 -> 28.0
Date: Thu, 10 Oct 2024 12:57:06 +0000
Message-ID: <347705.r2360232224@nixpkgs.nixlore.dev>
In-Reply-To: <347705@nixpkgs.nixlore.dev>
References: <347705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347705#pullrequestreview-2360232224
X-GitHub-Login: hodlinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ACK 48b4bd8dfa7bdf2a4d8e8a666e42b6ad3dd3ca50

Patch removal appears correct since https://github.com/bitcoin/bitcoin/commit/8acdf66540834b9f9cf28f16d389e8b6a48516d5 was merged in June.

Edited system flake (after checking commit history for added malware compared to NixOS/nixpkgs:master :smiley:  )...
```
nixpkgs.url = "github:0xB10C/nixpkgs/2024-10-bitcoin-27-to-28";
```
...ran...
```
$ nixshell -p bitcoind
```
```
$ which bitcoind
/nix/store/h8p3c3gdwdgl8xjwyya9xbxpp7s0vj5y-bitcoind-28.0/bin/bitcoind
```
```
$ bitcoind --version
Bitcoin Core version v28.0.0
Copyright (C) 2009-2024 The Bitcoin Core developers
...
```

Reviewed-by: hodlinator <hodlinator@users.noreply.github.com>
