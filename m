From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] forgejo: 7.0.10 -> 7.0.11
Date: Sat, 16 Nov 2024 19:30:57 +0000
Message-ID: <356533.c2480750832@nixpkgs.nixlore.dev>
In-Reply-To: <356533@nixpkgs.nixlore.dev>
References: <356533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356533#issuecomment-2480750832
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed for me a few times on aarch64-linux, in the check phase. I'll keep an eye on hydra to make sure it succeeds.

```
       > --- FAIL: TestWorkerPoolQueueActiveWorkers (2.04s)
       >     workerqueue_test.go:200:
       >         	Error Trace:	/build/source/modules/queue/workerqueue_test.go:200
       >         	Error:      	Not equal:
       >         	           	expected: 0
       >         	           	actual  : 1
       >         	Test:       	TestWorkerPoolQueueActiveWorkers
       >     workerqueue_test.go:216:
       >         	Error Trace:	/build/source/modules/queue/workerqueue_test.go:216
       >         	Error:      	Not equal:
       >         	           	expected: 0
       >         	           	actual  : 3
       >         	Test:       	TestWorkerPoolQueueActiveWorkers
```
