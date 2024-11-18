From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: re2 (test timeout)
Date: Mon, 18 Nov 2024 18:41:10 +0000
Message-ID: <357051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357051
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Labeled as "reproducible builds" because this is a timing/performance dependent bug. Builds must reproduce on CPUs of any speed.

## Steps To Reproduce

1. build re2

## Build log

Build Log
```
20/20 Test #16: exhaustive1_test .................***Timeout 1500.11 sec
Running main() from /build/source/googletest/src/gtest_main.cc
[==========] Running 2 tests from 1 test suite.
[----------] Global test environment set-up.
[----------] 2 tests from Repetition
[ RUN      ] Repetition.Simple
WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
I0000 00:00:1731951868.375463     619 tester.cc:86] Backtrack enabled
I0000 00:00:1731951868.375483     619 tester.cc:86] NFA enabled
I0000 00:00:1731951868.375485     619 tester.cc:86] DFA enabled
I0000 00:00:1731951868.375487     619 tester.cc:86] DFA1 enabled
I0000 00:00:1731951868.375489     619 tester.cc:86] OnePass enabled
I0000 00:00:1731951868.375491     619 tester.cc:86] BitState enabled
I0000 00:00:1731951868.375492     619 tester.cc:86] RE2 enabled
I0000 00:00:1731951868.375494     619 tester.cc:86] RE2a enabled
I0000 00:00:1731951868.375495     619 tester.cc:86] RE2b enabled


90% tests passed, 2 tests failed out of 20

Total Test time (real) = 1500.37 sec

The following tests FAILED:
         16 - exhaustive1_test (Timeout)
         19 - exhaustive_test (Timeout)
Errors while running CTest
FAILED: CMakeFiles/test.util
```
## Metadata

Doesn't matter

## Notify maintainers

@azahi @networkException

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357051
