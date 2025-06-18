From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsduck: fix sporadic test failures on Darwin
Date: Wed, 18 Jun 2025 05:00:26 +0000
Message-ID: <416483.c2982690121@nixpkgs.nixlore.dev>
In-Reply-To: <416483@nixpkgs.nixlore.dev>
References: <416483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416483#issuecomment-2982690121
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416483`
Commit: `88ce367f705ea4c0ba4f7d66844cbce7f53b739d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tsduck

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tsduck

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- tsduck

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- tsduck

---

Error logs: `aarch64-linux`

tsduck
<pre>condition: thread.start()

*** ThreadTest::DeleteWhenTerminated, assertion failure, utestThread.cpp, line 190
condition: thread->start()

*** ThreadTest::MutexTimeout, assertion failure, utestThread.cpp, line 258
condition: thread.start()

*** ThreadTest::Termination, assertion failure, utestThread.cpp, line 141
condition: thread.start()

*** TSProcessorTest::Processing, incorrect value, utestTSProcessor.cpp, line 230
expected: 5 ("5")
actual:   1 ("handler1.logs.size()")

*** FAILURES (6 tests FAILED, 643 passed, 6 assertions FAILED, 31807 passed)

make[2]: *** [Makefile:45: test-shared] Error 1
make[1]: *** [Makefile:42: test] Error 2
make: *** [Makefile:29: test] Error 2</pre>
