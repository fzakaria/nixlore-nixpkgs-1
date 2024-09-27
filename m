From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Fri, 27 Sep 2024 18:10:15 +0000
Message-ID: <344665.c2379810947@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2379810947
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash: line 1: /nix/store/jz1ji5q4cnc34g16dfzhqdalqzjm55nd-clang-wrapper-18.1.8/bin/strip: No such file or directory
make[6]: *** [../drivers/firmware/efi/libstub/Makefile:150: drivers/firmware/efi/libstub/alignedmem.stub.o] Error 127
```
