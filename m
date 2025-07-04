From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.7 -> 8.0.2
Date: Fri, 04 Jul 2025 08:10:23 +0000
Message-ID: <403628.c3034921382@nixpkgs.nixlore.dev>
In-Reply-To: <403628@nixpkgs.nixlore.dev>
References: <403628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403628#issuecomment-3034921382
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying that commit as a patch did not work:
```nix
Running phase: patchPhase
applying patch /nix/store/xw8y4qdqdx8s472x4w2wg84q4avy2ac5-redis-5.0-use-system-jemalloc.patch
patching file src/Makefile
Hunk #1 succeeded at 279 with fuzz 1 (offset 50 lines).
applying patch /nix/store/3iy92f1g127na3k6yw6y4nfnppba3w16-14034.patch
patching file tests/integration/replication-rdbchannel.tcl
Hunk #2 FAILED at 295.
Hunk #3 succeeded at 433 (offset -3 lines).
1 out of 3 hunks FAILED -- saving rejects to file tests/integration/replication-rdbchannel.tcl.rej
```
