From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.7 -> 8.0.2
Date: Fri, 04 Jul 2025 07:33:51 +0000
Message-ID: <403628.c3034830149@nixpkgs.nixlore.dev>
In-Reply-To: <403628@nixpkgs.nixlore.dev>
References: <403628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403628#issuecomment-3034830149
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is:

```
*** [err]: Test master connection drops while streaming repl buffer into the db in tests/integration/replication-rdbchannel.tcl
```

Upstream has one commit for this file that is still unreleased and "fixes a flaky integration test": https://github.com/redis/redis/commit/a0b22576b8b1d8c0b4eb5aa5cf8b3346f6691196

This might also be unrelated, though.
