From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.pgvector: 0.2.4 -> 0.3.2; postgresql16Packages.pgvector: 0.6.2 -> 0.7.4
Date: Thu, 22 Aug 2024 10:07:09 +0000
Message-ID: <336456.c2304279251@nixpkgs.nixlore.dev>
In-Reply-To: <336456@nixpkgs.nixlore.dev>
References: <336456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336456#issuecomment-2304279251
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336456` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- khoj
- khoj.dist
- python311Packages.private-gpt
- python311Packages.private-gpt.dist

  6 packages failed to build:

- python311Packages.llama-index-vector-stores-postgres
- python311Packages.llama-index-vector-stores-postgres.dist
- python311Packages.pgvector
- python311Packages.pgvector.dist
- python312Packages.pgvector
- python312Packages.pgvector.dist

  10 packages built:

- postgresql12JitPackages.pgvector
- postgresql12Packages.pgvector
- postgresql13JitPackages.pgvector
- postgresql13Packages.pgvector
- postgresql14JitPackages.pgvector
- postgresql14Packages.pgvector
- postgresql15JitPackages.pgvector
- postgresql15Packages.pgvector
- postgresqlJitPackages.pgvector (postgresql16JitPackages.pgvector)
- postgresqlPackages.pgvector (postgresql16Packages.pgvector)
