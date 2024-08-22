From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.pgvector: 0.2.4 -> 0.3.2; postgresql16Packages.pgvector: 0.6.2 -> 0.7.4
Date: Thu, 22 Aug 2024 03:08:42 +0000
Message-ID: <336456.c2303588129@nixpkgs.nixlore.dev>
In-Reply-To: <336456@nixpkgs.nixlore.dev>
References: <336456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336456#issuecomment-2303588129
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336456` at 05238c96 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- khoj
- python311Packages.llama-index-vector-stores-postgres
- python311Packages.private-gpt

  2 packages failed to build:

- python311Packages.pgvector <https://gist.github.com/natsukium/ec23202b4ced915b20a3fe8cee471b0f>
- python312Packages.pgvector <https://gist.github.com/natsukium/c9a9d561ac6b4d57130b0ada32222683>

  10 packages built successfully:

- postgresql12JitPackages.pgvector
- postgresql12Packages.pgvector
- postgresql13JitPackages.pgvector
- postgresql13Packages.pgvector
- postgresql14JitPackages.pgvector
- postgresql14Packages.pgvector
- postgresql15JitPackages.pgvector
- postgresql15Packages.pgvector
- postgresql16JitPackages.pgvector
- postgresql16Packages.pgvector

--------

Result of `nixpkgs-review pr 336456` at 05238c96 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- khoj

  2 packages failed to build:

- python311Packages.llama-index-vector-stores-postgres <https://gist.github.com/natsukium/fcf03af9d2f011dcb57ecbc27b742775>
- python311Packages.private-gpt

  12 packages built successfully:

- postgresql12JitPackages.pgvector
- postgresql12Packages.pgvector
- postgresql13JitPackages.pgvector
- postgresql13Packages.pgvector
- postgresql14JitPackages.pgvector
- postgresql14Packages.pgvector
- postgresql15JitPackages.pgvector
- postgresql15Packages.pgvector
- postgresql16JitPackages.pgvector
- postgresql16Packages.pgvector
- python311Packages.pgvector
- python312Packages.pgvector
