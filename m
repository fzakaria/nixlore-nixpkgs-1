From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domino-chain: init at 1.1
Date: Wed, 30 Oct 2024 10:53:20 +0000
Message-ID: <315862.r2404390044@nixpkgs.nixlore.dev>
In-Reply-To: <315862@nixpkgs.nixlore.dev>
References: <315862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315862#pullrequestreview-2404390044
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately the build fails with
```
$ nix run github:nixos/nixpkgs?rev=f4d63b94689ad83130d391d945c410f276c062c2#domino-chain
Using portable datadir: ./data
File not found: ./data/domino-chain/images/dominoes.png
Segmentation fault (core dumped)
```
