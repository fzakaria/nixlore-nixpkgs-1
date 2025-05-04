From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azmq: update and pin boost
Date: Sun, 04 May 2025 05:06:28 +0000
Message-ID: <403429.c2849010175@nixpkgs.nixlore.dev>
In-Reply-To: <403429@nixpkgs.nixlore.dev>
References: <403429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403429#issuecomment-2849010175
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failures are during test runs:

```
85% tests passed, 6 tests failed out of 40

Total Test time (real) =   0.10 sec

The following tests FAILED:
         13 - Tcp Dynamic Binding Expressions (Failed)
         23 - Async send/receive copies buffer refs (Failed)
         28 - Socket Monitor (Subprocess aborted)
         29 - Attach Method (Failed)
         30 - Pub/Sub (Failed)
         31 - Loopback (Failed)
Errors while running CTest
FAILED: CMakeFiles/test.util 
cd /tmp/nix-build-azmq-1.0.3-unstable-2025-01-19.drv-0/source/build && /nix/store/bhlxbydiiasxicqxyd3vzh502dx421ql-cmake-3.31.6/bin/ctest --force-new-ctest-process
ninja: build stopped: subcommand failed.
```

Confirmed same failures happen even without version bump.
