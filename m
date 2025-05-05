From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: arm64 and Darwin ZHF fixes
Date: Mon, 05 May 2025 17:20:50 +0000
Message-ID: <404240.c2851713444@nixpkgs.nixlore.dev>
In-Reply-To: <404240@nixpkgs.nixlore.dev>
References: <404240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404240#issuecomment-2851713444
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, it's a different failure.

```
**** FAILED: process/kill-long-running-child
/nix/store/9xx78bdbzpfp2r5ydd9r3a0ap3b467m8-coreutils-9.7/bin/sleep
created
process exited with Signaled(9)
Complete(false) called
---- Passed: process/long-running-child
---- Passed: process/_TestNonExecutablePathResultsInExecveError
---- Passed: process/PrintvOrdering
---- Passed: process/STDERR
---- Passed: process/STDIN-STDOUT
---- Passed: process/STDIN-WriteBuf
---- Passed: process/wait-on-closed-process-twice
---- Passed: process/WritevOrdering
---- Passed: promises/Promise.flatten_next_first_has_fulfill_error
---- Passed: promises/Promise.flatten_next_happy_path
---- Passed: promises/Promise.flatten_next_reject_first
---- Passed: promises/Promise.flatten_next_second_has_fulfill_error
---- Passed: promises/Promise
---- Passed: promises/Promise.add
---- Passed: promises/Promise.select
---- Passed: promises/Promise.join
---- Passed: promises/Promise.join
---- Passed: promises/Promise.timeout
---- Passed: random/MT
---- Passed: random/Random.shuffle
---- Passed: random/splitmix64
---- Passed: random/xoroshiro128+
---- Passed: random/xoroshiro128**
---- Passed: random/xorshift128+
---- Passed: runtime_info/ActorStatsLinks
---- Passed: runtime_info/SchedulerLinks
---- Passed: runtime_info/SchedulerStatsLinks
---- Passed: serialise/Arrays
---- Passed: serialise/BoxedMachineWord
---- Passed: serialise/Failures
---- Passed: serialise/Simple
---- Passed: strings/CommonPrefix
---- Passed: time/Nanos
---- Passed: time/PosixDate
---- Passed: signals/INT
----
---- 366 tests ran.
---- Passed: 365
**** FAILED: 1 test, listed below:
**** FAILED: process/kill-long-running-child

```
