From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: 20210117 -> 20241230
Date: Mon, 19 May 2025 17:15:31 +0000
Message-ID: <408460.c2891742311@nixpkgs.nixlore.dev>
In-Reply-To: <408460@nixpkgs.nixlore.dev>
References: <408460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408460#issuecomment-2891742311
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408460`
Commit: `484ab5679773f0b60351eb212de9f3d0412a7808`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- c0

  :x: 1 package failed to build:

- smlfut

  :white_check_mark: 11 packages built:

- ceptre
- initool
- lunarml
- lunarml.doc
- metis-prover
- mlkit
- mlton (mlton20241230)
- redprl
- smlfmt
- smlpkg
- urweb

---
### `x86_64-darwin`

  :x: 13 packages failed to build:

- c0
- ceptre
- initool
- lunarml
- lunarml.doc
- metis-prover
- mlkit
- mlton (mlton20241230)
- redprl
- smlfmt
- smlfut
- smlpkg
- urweb

---
### `aarch64-darwin`

  :x: 13 packages failed to build:

- c0
- ceptre
- initool
- lunarml
- lunarml.doc
- metis-prover
- mlkit
- mlton (mlton20241230)
- redprl
- smlfmt
- smlfut
- smlpkg
- urweb

---

Error logs: `x86_64-linux`

smlfut
<pre>[compiling body of functor ArrayTest (from source test.mlb->test_mono.sml) begin]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code1.s]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code3.s]
[compiling body of functor ArrayTest end]
[compiling body of functor ArrayTest (from source test.mlb->test_mono.sml) begin]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code4.s]
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code6.s]
[compiling body of functor ArrayTest end]
cd test_mlton_mono && ./test
test_fails failed: Got unexpected error: Error: division by zero

Backtrace:
-> #0  test/test.fut:9:25-27
   #1  test/test.fut:9:1-27

make: *** [Makefile:41: run_test_mlton_mono] Error 1
make: *** Waiting for unfinished jobs....
[wrote X64 code file:   test_mlkit/../test/MLB/RI/test_mono.sml.code7.s]
[wrote X64 code file:   MLB/RI/base-link_objects.s]
[wrote executable file: test_mlkit/test]</pre>

---

Error logs: `x86_64-darwin`

mlton
<pre>testing smith-normal-form
testing string-concat
testing tailfib
testing tailmerge
testing tak
testing tensor
testing tsp
testing tyan
testing vector-rev
testing vector32-concat
testing vector64-concat
testing vliw
testing wc-input1
testing wc-scanStream
testing zebra
testing zern
testing mllex
testing mlyacc
testing mlprof
make: *** [Makefile:45: check] Error 1</pre>

---

Error logs: `aarch64-darwin`

mlton
<pre>testing smith-normal-form
testing string-concat
testing tailfib
testing tailmerge
testing tak
testing tensor
testing tsp
testing tyan
testing vector-rev
testing vector32-concat
testing vector64-concat
testing vliw
testing wc-input1
testing wc-scanStream
testing zebra
testing zern
testing mllex
testing mlyacc
testing mlprof
make: *** [Makefile:45: check] Error 1</pre>
