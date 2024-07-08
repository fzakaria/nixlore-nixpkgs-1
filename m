From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Mon, 08 Jul 2024 21:42:37 +0000
Message-ID: <325615.c2215398656@nixpkgs.nixlore.dev>
In-Reply-To: <325615@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#issuecomment-2215398656
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325615` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- sortmerna

  9 packages failed to build:

- blockbook
- electrs
- matrix-conduit
- polkadot
- rocksdb_6_23
- rocksdb_6_23.tools
- solana-cli
- solana-validator
- stalwart-mail

  11 packages built:

- chickenPackages_5.chickenEggs.rocksdb
- fulcrum
- rocksdb
- rocksdb.tools
- rocksdb_7_10
- rocksdb_7_10.tools
- rocksdb_8_11
- rocksdb_8_11.tools
- rocksdb_8_3
- rocksdb_8_3.tools
- surrealdb
