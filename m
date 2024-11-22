From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.1.34 -> 1.1.36
Date: Fri, 22 Nov 2024 11:09:16 +0000
Message-ID: <357597.c2493503369@nixpkgs.nixlore.dev>
In-Reply-To: <357597@nixpkgs.nixlore.dev>
References: <357597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357597#issuecomment-2493503369
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Running phase: postPatchelf
       > dyld[69576]: Symbol not found: _ubrk_clone
       >   Referenced from: /nix/store/zz94xy01809rlwp70hakg5ws10acma3v-bun-1.1.36/bin/bun
       >   Expected in: /usr/lib/libicucore.A.dylib
       > /nix/store/nwvga652738sh96zj456ry0xfnh9sjzv-stdenv-darwin/setup: line 1725: 69576 Abort trap: 6           SHELL="bash" $out/bin/bun completions $completions_dir
       For full logs, run 'nix log /nix/store/zhlf2ps8dp2khlk6xpyzhc0mnfif9m15-bun-1.1.36.drv'.
```

https://github.com/oven-sh/bun/issues/6035
