From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbtscan: init at 1.7.2-unstable-2022-10-29
Date: Sat, 17 Feb 2024 15:36:06 +0000
Message-ID: <289549.r1886597272@nixpkgs.nixlore.dev>
In-Reply-To: <289549@nixpkgs.nixlore.dev>
References: <289549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289549#pullrequestreview-1886597272
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/289549#issuecomment-1950236396)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-289549-1]$ ./results/nbtscan/bin/nbtscan 

NBTscan version 1.7.2.
This is a free software and it comes with absolutely no warranty.
You can use, distribute and modify it under terms of GNU GPL 2+.


Usage:
nbtscan [-v] [-d] [-e] [-l] [-t timeout] [-b bandwidth] [-r] [-q] [-s separator] [-m retransmits] (-f filename)|(<scan_range>)
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
