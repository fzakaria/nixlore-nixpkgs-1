From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.debugpy after #365740
Date: Fri, 27 Dec 2024 20:31:14 +0000
Message-ID: <368636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368636
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

build python312Packages.debugpy after #365740 at nixpkgs/master

## Build log
```
  /nix/store/qjqc60gzd0hpzb0qhhvblys3i748i1hg-nixos-system-a7-25.05.20241227.e752b73.drv
building '/nix/store/d3vg6ya9b50dnh3mj5phk2jz1759lh1n-source.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/d3vg6ya9b50dnh3mj5phk2jz1759lh1n-source.drv':
         specified: sha256-jq/0Z6Oo/9gjJlziYJIjIC5i9YMayUdPYSGTjnDL8yU=
            got:    sha256-C/cLUMQNmiLn3z93LOg++3WeDUihMR9O3XKouL4uPqw=
note: keeping build directory '/tmp/nix-build-source.drv-1/build'
error: 1 dependencies of derivation '/nix/store/ly0z5qr8lr35fzhf3vjybirkbsz0d8ab-python3.12-debugpy-1.8.11.drv' failed to build
```
## Additional context

## Metadata

## Notify maintainers

@kira-bruneau

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368636
