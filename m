From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: support cross compilation
Date: Fri, 08 Dec 2023 16:45:20 +0000
Message-ID: <269169.r1772798541@nixpkgs.nixlore.dev>
In-Reply-To: <269169@nixpkgs.nixlore.dev>
References: <269169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269169#pullrequestreview-1772798541
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm `pkgsCross.aarch64-multiplatform.ostree` compiles:
```console
❯ file ./result/bin/ostree 
./result/bin/ostree: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/m477n4gfp2kmw637q0swbpcz2cj6d78g-glibc-aarch64-unknown-linux-gnu-2.38-27/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped
```

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>
