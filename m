From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.26 -> 0.3.27
Date: Tue, 09 Apr 2024 21:16:34 +0000
Message-ID: <301733.c2046065928@nixpkgs.nixlore.dev>
In-Reply-To: <301733@nixpkgs.nixlore.dev>
References: <301733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301733#issuecomment-2046065928
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic` variant fails to build on linux x86_64
```
***** XERBLA WAS CALLED WITH INFO = 9 INSTEAD OF 14 in cblas_cgemm3 *******

Program received signal SIGSEGV: Segmentation fault - invalid memory reference.

Backtrace for this error:
#0  0x111a9ee in ???
/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash: line 1: 61308 Segmentation fault      (core dumped) OPENBLAS_NUM_THREADS=2 ./xccblat3_3m < cin3_3m
```
cc @NixOS/static any ideas?
