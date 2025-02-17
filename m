From: "mdesmedt" <mdesmedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonhax: init at 1.0.5
Date: Mon, 17 Feb 2025 18:45:38 +0000
Message-ID: <369861.c2663877527@nixpkgs.nixlore.dev>
In-Reply-To: <369861@nixpkgs.nixlore.dev>
References: <369861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369861#issuecomment-2663877527
X-GitHub-Login: mdesmedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package might not work as-is in NixOS. Because the protonhax script fails for me both when installed in ~/.local/bin or using your package.nix. Here is what happens when I try to run something within a running appid with `protonhax run`:

```
> protonhax run 123456 foo.exe
ERROR: ld.so: object '/home/anji/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
cat: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
/nix/store/40mii2g0yr2hbrz0mhvf7jq76iw3fhik-protonhax-1.0.5/bin/.protonhax-wrapped: line 63: exec: : not found
```
