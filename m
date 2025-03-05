From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fex: 2502 -> 2503
Date: Wed, 05 Mar 2025 19:27:59 +0000
Message-ID: <387366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387366
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Release notes: https://fex-emu.com/FEX-2503/

The realpath patch was conflicting because of this PR: https://github.com/FEX-Emu/FEX/pull/4343
Looking at it, it seems that they made finding the path more robust (using `/proc/self/exe` instead of `argv[0]`), so maybe the issue that the patch was addressing is now fixed? @andre4ik3, could you please test that? (I don't use binfmt so I don't know how to reproduce the original issue.)

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/387366
base-commit: a99d0352de4e053b0880a8b891be98c91ea4912e
