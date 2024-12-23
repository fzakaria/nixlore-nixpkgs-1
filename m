From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 9.7.4 -> 9.8.4
Date: Mon, 23 Dec 2024 15:43:56 +0000
Message-ID: <364813.r2520816517@nixpkgs.nixlore.dev>
In-Reply-To: <364813@nixpkgs.nixlore.dev>
References: <364813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364813#pullrequestreview-2520816517
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
╰─λ results/rocksdb.tools-x86_64-linux/bin/ldb --version
ldb from RocksDB 9.8.4
```

Also, conduwuit seems to run some rocksdb tests during `checkPhase`.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
