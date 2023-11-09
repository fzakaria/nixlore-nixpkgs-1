From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cassandra-driver: 3.26.0 -> 3.28.0
Date: Thu, 09 Nov 2023 03:47:33 +0000
Message-ID: <266334.c1803118601@nixpkgs.nixlore.dev>
In-Reply-To: <266334@nixpkgs.nixlore.dev>
References: <266334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266334#issuecomment-1803118601
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266334` at 0981d534 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.cassandra-driver <https://gist.github.com/natsukium/3340c2796809399ea3119cfe6fa375c1>
- python311Packages.cassandra-driver <https://gist.github.com/natsukium/4fcc18929e27aa6b54f2a0c1d4165c3e>

I guess that failure is related to my sandbox environment.

--------

Result of `nixpkgs-review pr 266334` at 0981d534 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python310Packages.cassandra-driver
- python311Packages.cassandra-driver
