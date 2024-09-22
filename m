From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen: patch with XSA-462
Date: Sun, 22 Sep 2024 16:06:35 +0000
Message-ID: <343753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343753
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Patches Xen with XSA 462.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Tested, as applicable:
  - XTF PoC test, if available, passes.
  - Nothing seems to immediately explode.
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - **Note:** This is only important if the XSA affects the Xen development libraries.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/343753
base-commit: 2cfef8ba8862295839a04eb575bf92ab542a8466
