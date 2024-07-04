From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Thu, 04 Jul 2024 22:39:28 +0000
Message-ID: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
**Required by #324911.**
- Updates Xen to 4.16.6, 4.17.4, 4.18.2 and 4.19.0 on nixpkgs/master.
- Marks a couple of packages as broken, as they are outdated, and their older versions do not seem to support Xen 4.19.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- Built with sandboxing enabled.
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - `pkg-config` test passes successfully.
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Closes #320335, closes #26899.
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324693
base-commit: c3392ad349a5227f4a3464dce87bcc5046692fce
