From: "mknudsen" <mknudsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: valgrind fails to build on macOS
Date: Sat, 29 Mar 2025 18:03:57 +0000
Message-ID: <394843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394843
X-GitHub-Login: mknudsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I tried installing a piece of software which has valgrind as a transitive dependency. It fails to build with 

> configure: error: Valgrind works on Darwin 10.x, 11.x, 12.x, 13.x, 14.x, 15.x, 16.x and 17.x (Mac OS X 10.6/7/8/9/10/11 and macOS 10.12/13)

Which, as far as I can tell, I am using (15.x).

## Steps To Reproduce

    nix-shell -p portfolio

or

    nix-shell -p valgrind 

## Expected behavior

Both portfolio and valgrind to build

## Metadata

nix-env (Nix) 2.24.12

## Additional context

- Darwin mymachine.local 24.3.0 Darwin Kernel Version 24.3.0: Thu Jan  2 20:24:23 PST 2025; root:xnu-11215.81.4~3/RELEASE_ARM64_T6031 arm64
- macOS 15.3.2 (24D81)
- output of `nix-store -l /nix/store/cqdjgy0nnmy4zyym7m39nzhcwwkvvdr2-valgrind-3.24.0.drv` [nix_store_l_cqdjgy0nnmy4zyym7m39nzhcwwkvvdr2-valgrind-3.24.0.drv.txt](https://github.com/user-attachments/files/19522421/nix_store_l_cqdjgy0nnmy4zyym7m39nzhcwwkvvdr2-valgrind-3.24.0.drv.txt)

## Checklist

- [x] checked [latest Nix manual] \([source])
- [x] checked [open bug issues and pull requests] for possible duplicates

[latest Nix manual]: https://nixos.org/manual/nix/unstable/
[source]: https://github.com/NixOS/nix/tree/master/doc/manual/source
[open bug issues and pull requests]: https://github.com/NixOS/nix/labels/bug

---

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394843
