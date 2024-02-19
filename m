From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: enable cross compilation
Date: Mon, 19 Feb 2024 21:34:14 +0000
Message-ID: <286473.c1953183205@nixpkgs.nixlore.dev>
In-Reply-To: <286473@nixpkgs.nixlore.dev>
References: <286473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286473#issuecomment-1953183205
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg failure is apparently when building nix?

```
t5601-clone.sh ..................................... ok                 
[914/4278] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/LoadStoreOpt.cpp.o
ran test tests/gc-concurrent.sh... [PASS]
error: builder for '/nix/store/ya7zn183wvyblvx4j0h9ddhl7r9byi8r-nix-2.3.17.drv' failed with exit code 2;
       last 10 log lines:
       > ran test tests/gc.sh... [PASS]
       > ran test tests/signing.sh... [PASS]
       > ran test tests/binary-cache.sh... [PASS]
       > ran test tests/user-envs.sh... [PASS]
       > ran test tests/remote-store.sh... [PASS]
       > ran test tests/lang.sh... [PASS]
       > ran test tests/fixed.sh... [PASS]
       > ran test tests/gc-auto.sh... [PASS]
       > ran test tests/timeout.sh... [PASS]
       > ran test tests/gc-concurrent.sh... [PASS]
       For full logs, run 'nix log /nix/store/ya7zn183wvyblvx4j0h9ddhl7r9byi8r-nix-2.3.17.drv'.
```
