From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.38 -> 2.0
Date: Sat, 04 Nov 2023 15:54:59 +0000
Message-ID: <265362.c1793482304@nixpkgs.nixlore.dev>
In-Reply-To: <265362@nixpkgs.nixlore.dev>
References: <265362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265362#issuecomment-1793482304
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[**id: macstadium-x86-44911507 ╱ system: x86_64-darwin ╱**](https://logs.ofborg.org/?key=nixos/nixpkgs.265362&attempt_id=2ac562f8-6359-4695-b467-d58823b037e5)

```
../build-aux/test-driver: line 112: 87026 Trace/BPT trap: 5       "$@" >> "$log_file" 2>&1
FAIL: test_sidebar
=====================================
   Geany 2.0: tests/test-suite.log
=====================================
# TOTAL: 2
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
.. contents:: :depth: 2
FAIL: test_sidebar
==================
TAP version 13
# random seed: R02S127b69c97c7c357eb940af77b66751c8
(/private/tmp/nix-build-geany-2.0.drv-0/geany-2.0/tests/.libs/test_sidebar:87026): Gdk-WARNING **: 05:28:47.745: Failed to initialize CVDisplayLink!
FAIL test_sidebar (exit status: 133)
```
https://github.com/geany/geany/blob/2.0.0/tests/test_sidebar.c

I currently don't have a means to test on Darwin, so I'd need help here from somebody who can.
