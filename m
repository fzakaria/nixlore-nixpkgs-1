From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cuda_cuobjdump: $out is empty
Date: Sun, 10 Dec 2023 11:11:25 +0000
Message-ID: <273321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273321
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Possibly a regression after https://github.com/NixOS/nixpkgs/pull/256324
```
❯ NIXPKGS_ALLOW_UNFREE=1 nix-build '<nixpkgs>' -A cudaPackages.cuda_cuobjdump
/nix/store/lsxdv3c2j58x1q0kjrj0lh4cwv0bhjy6-cuda_cuobjdump-11.8.86
❯ ls result/
LICENSE      nix-support/
```
CC @NixOS/cuda-maintainers

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273321
