From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/macos-builder: pin `stateVersion`
Date: Mon, 16 Sep 2024 19:23:02 +0000
Message-ID: <342380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342380
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Pin `stateVersion` in the `darwin-builder` profile; it would previously fail to eval whenever a module depended on `stateVersion`, causing maintainance issues for seemingly unrelated modules.

Closes #325610
Supercedes #325674, in which discussion I suggested this solution instead of blocking an arbitrary set of modules from using `stateVersion`.


## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- No applicable tests in `nixos/tests`
- [x] Tested compilation of all affected packages using `nixpkgs-review`
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342380
base-commit: 9fcab61d4887fd7508b21ec4568f3d0ce982fefa
