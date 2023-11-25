From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pgvector: 0.2.3 -> 0.2.4
Date: Sat, 25 Nov 2023 09:59:19 +0000
Message-ID: <269751.c1826269491@nixpkgs.nixlore.dev>
In-Reply-To: <269751@nixpkgs.nixlore.dev>
References: <269751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269751#issuecomment-1826269491
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgvector on aarch64-darwin fails because of darwin sandbox.

Result of `nixpkgs-review pr 269751` at 15b9f1be run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.pgvector <https://gist.github.com/natsukium/60838826113536af569c1c358ade3446>
- python311Packages.pgvector <https://gist.github.com/natsukium/2bdc955eba5dd9b4002bb71703d644df>

  2 packages built successfully:

- python310Packages.sqlmodel
- python311Packages.sqlmodel

--------

Result of `nixpkgs-review pr 269751` at 15b9f1be run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python310Packages.pgvector
- python310Packages.sqlmodel
- python311Packages.pgvector
- python311Packages.sqlmodel
