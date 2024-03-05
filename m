From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: enable cross-compilation
Date: Tue, 05 Mar 2024 23:16:06 +0000
Message-ID: <292608.c1979798910@nixpkgs.nixlore.dev>
In-Reply-To: <292608@nixpkgs.nixlore.dev>
References: <292608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292608#issuecomment-1979798910
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds, I am unable to reproduce the error encountered by both you and ofborg: Running `nix-build -A pkgsCross.aarch64-multiplatform.hare` on my `x86_64` machine does build the derivation with an `aarch64` executable as it's shown by running the `file` command on it:

```console
[user@hostname: ~/nixpkgs] $ file ./result/bin/.hare-wrapped
./result/bin/.hare-wrapped: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, not stripped
```
