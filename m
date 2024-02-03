From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Sat, 03 Feb 2024 10:00:51 +0000
Message-ID: <262107.c1925251870@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1925251870
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sbcl> Status:
sbcl>  Skipped (broken):   gethash-concurrency.pure.lisp / (HASH-TABLE UNSYNCHRONIZED)
sbcl>  Skipped (broken):   hash.pure.lisp / (HASH-TABLE GC-SMASHED-CELL-LIST)
sbcl>  Expected failure:   hash.pure.lisp / SXHASH-ON-DISPLACED-STRING
sbcl>  Failure:            solist.pure.lisp / CONCURRENTLY-INSERT-SAME-KEYS/STRING
sbcl>  Failure:            solist.pure.lisp / CONCURRENTLY-INSERT-SAME-KEYS/OBJECT
sbcl>  Expected failure:   block-compile.impure.lisp / BLOCK-COMPILE-TOP-LEVEL-CLOSURES.SAME-ENVIRONMENT.LOCAL-CALLS
sbcl>  Expected failure:   compiler-2.impure.lisp / TOP-LEVEL-CLOSURE-SEPARATE-COMPONENT
sbcl>  Expected failure:   compiler-2.impure.lisp / TOP-LEVEL-CLOSURE-SEPARATE-COMPONENT.2
sbcl>  Expected failure:   full-eval.impure.lisp / INLINE-FUN-CAPTURES-DECL
sbcl>  Expected failure:   gc.impure.lisp / M-A-O-THREADLOCALLY-PRECISE
sbcl>  Expected failure:   gc.impure.lisp / REPEATABLY-COUNT-ALLOCATED-OBJECTS
sbcl>  Expected failure:   gc.impure.lisp / PIN-ALL-CODE-WITH-GC-ENABLED
sbcl>  Skipped (broken):   gc.impure.lisp / CODE-ITERATION-FAST
sbcl>  Skipped (broken):   gc.impure.lisp / PAGE-PROTECTED-P
sbcl>  Expected failure:   packages.impure.lisp / USE-PACKAGE-CONFLICT-SET
sbcl>  Expected failure:   packages.impure.lisp / IMPORT-SINGLE-CONFLICT
sbcl>  Skipped (broken):   run-program.impure.lisp / (RUN-PROGRAM AUTOCLOSE-STREAMS)
sbcl>  Expected failure:   traceroot.impure.lisp / (SEARCH-ROOTS STACK-INDIRECT)
sbcl>  Expected failure:   traceroot.impure.lisp / TRACEROOT-COLLAPSE-LISTS
sbcl>  (38 tests skipped for this combination of platform and features)
sbcl> test failed, expected 104 return code, got 1
error: builder for '/nix/store/qlhj70qazk5dvrihlxkq9kk2n631nl5y-sbcl-2.4.1.drv' failed with exit code 1;
```

Weird!
