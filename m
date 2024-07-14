From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dnslib: 0.9.24 -> 0.9.25
Date: Sun, 14 Jul 2024 12:36:54 +0000
Message-ID: <325560.c2227333212@nixpkgs.nixlore.dev>
In-Reply-To: <325560@nixpkgs.nixlore.dev>
References: <325560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325560#issuecomment-2227333212
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325560` at f1828861 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- localstack <https://gist.github.com/natsukium/9f83fb7bd08f2eed4c7f8b18d9207610> (python312Packages.localstack)
- python311Packages.localstack <https://gist.github.com/natsukium/359e58d0e448be333e6fe8ea3af3de07>
- visidata <https://gist.github.com/natsukium/b58f464edbc80b3e82995b90b53bce13>

  5 packages built successfully:

- dnschef
- python311Packages.dnslib
- python311Packages.localstack-ext
- python312Packages.dnslib
- python312Packages.localstack-ext
