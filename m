From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.1.20 -> 1.1.24
Date: Thu, 22 Aug 2024 04:00:10 +0000
Message-ID: <334890.c2303627104@nixpkgs.nixlore.dev>
In-Reply-To: <334890@nixpkgs.nixlore.dev>
References: <334890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334890#issuecomment-2303627104
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(gdb) run
Starting program: /nix/store/jd64j41kciymj76fic7xrfiswkjjb3bg-bun-1.1.25/bin/bun

Program received signal SIGSEGV, Segmentation fault.
_dl_check_map_versions (map=map@entry=0xfffff7fff350, verbose=verbose@entry=1, trace_mode=trace_mode@entry=0) at dl-version.c:263
warning: 263	dl-version.c: No such file or directory
```

https://github.com/bminor/glibc/blob/ef321e23c20eebc6d6fb4044425c00e6df27b05f/elf/dl-version.c#L263

Seems like there would be something wrong in the patched ELF…
