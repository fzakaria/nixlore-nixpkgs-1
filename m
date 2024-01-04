From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raft-cowsql: 0.18.3 -> 0.19.1
Date: Thu, 04 Jan 2024 19:42:52 +0000
Message-ID: <278747.c1877664248@nixpkgs.nixlore.dev>
In-Reply-To: <278747@nixpkgs.nixlore.dev>
References: <278747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278747#issuecomment-1877664248
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing tests on the package.

```
init/metadataOneAndTwoSameVersion                           [ ERROR ]
Error: test/integration/test_uv_init.c:265: assertion failed: _rv == RAFT_CORRUPT (18 == 12)
Error: child killed by signal 6 (Aborted)
```

@ofborg build raft-cowsql raft-cowsql.passthru.tests
