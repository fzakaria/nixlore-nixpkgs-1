From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: fix broken darwin build
Date: Mon, 08 Jul 2024 20:10:01 +0000
Message-ID: <325615.c2215158952@nixpkgs.nixlore.dev>
In-Reply-To: <325615@nixpkgs.nixlore.dev>
References: <325615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325615#issuecomment-2215158952
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 325615` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 20 packages failed to build:
> 
>     * blockbook
> 
>     * chickenPackages_5.chickenEggs.rocksdb
> 
>     * electrs
> 
>     * fulcrum
> 
>     * matrix-conduit
> 
>     * polkadot
> 
>     * rocksdb
> 
>     * rocksdb.tools
> 
>     * rocksdb_6_23
> 
>     * rocksdb_6_23.tools
> 
>     * rocksdb_7_10
> 
>     * rocksdb_7_10.tools
> 
>     * rocksdb_8_11
> 
>     * rocksdb_8_11.tools
> 
>     * rocksdb_8_3
> 
>     * rocksdb_8_3.tools
> 
>     * solana-cli
> 
>     * solana-validator
> 
>     * stalwart-mail
> 
>     * surrealdb

hmm, not sure what went wrong that all packages didn't build for you; my results posted just above.

Could you post the build log for the failure you're seeing on `rocksdb` please? 🙏
