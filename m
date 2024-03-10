From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: drop redundant `pin-to-gcc12-if-gcc13`
Date: Sun, 10 Mar 2024 21:05:23 +0000
Message-ID: <294800.c1987362317@nixpkgs.nixlore.dev>
In-Reply-To: <294800@nixpkgs.nixlore.dev>
References: <294800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294800#issuecomment-1987362317
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 294800` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages failed to build:

- blockbook
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- electrs
- fulcrum
- qemu_full
- qemu_full.debug
- qemu_full.ga
- rippled
- rippled-validator-keys-tool
- rocksdb_6_23
- rocksdb_6_23.tools
- rocksdb_7_10
- rocksdb_7_10.tools
- samba4Full
- samba4Full.dev
- samba4Full.man

  10 packages built:

- chickenPackages_5.chickenEggs.rocksdb
- matrix-conduit
- polkadot
- rocksdb
- rocksdb.tools
- solana-cli
- solana-validator
- sortmerna
- stalwart-mail
- surrealdb
