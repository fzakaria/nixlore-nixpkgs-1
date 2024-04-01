From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickwit: 0.8.0 -> 0.8.1, default config file
Date: Mon, 01 Apr 2024 11:19:12 +0000
Message-ID: <300660.c2029606497@nixpkgs.nixlore.dev>
In-Reply-To: <300660@nixpkgs.nixlore.dev>
References: <300660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300660#issuecomment-2029606497
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this still fails on my 128 GB RAM machine with:

```
thread 'actors::indexer::tests::test_indexer_triggers_commit_on_timeout' panicked at quickwit-indexing/src/actors/indexer.rs:1039:9:
assertion `left == right` failed
  left: MemoryLimit
 right: Timeout
```

See: https://github.com/NixOS/nixpkgs/issues/289000#issuecomment-2029514548
