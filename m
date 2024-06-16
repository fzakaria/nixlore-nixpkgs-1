From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig2: fix cross-building
Date: Sun, 16 Jun 2024 08:48:48 +0000
Message-ID: <310104.c2171268055@nixpkgs.nixlore.dev>
In-Reply-To: <310104@nixpkgs.nixlore.dev>
References: <310104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310104#issuecomment-2171268055
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compiling worked for me

```
❯ ./result/bin/swig
Must specify an input file. Use -help for available options.

❯ file ./result/bin/swig
./result/bin/swig: ELF 64-bit LSB executable, ARM aarch64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/s5wxag65m62a2bg2lg82jb3nqc42wyi6-glibc-aarch64-unknown-linux-gnu-2.39-31/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped
```
