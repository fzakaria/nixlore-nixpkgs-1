From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bookletimposer: remove + maintainer email address update
Date: Mon, 01 Jan 2024 17:17:04 +0000
Message-ID: <278100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278100
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

As the NixOS package maintainer, I recommend deleting the BookletImposer package. This PR deletes BookletImposer, as it is now broken both on unstable and 23.11, and seems unmaintained.

The package stopped working with PyPDF 3.0, which NixOS now uses. The forge is now down, and I tried contacting the author by mail without answer as of today. I think removing this package from unstable and 23.11 makes sense.

## Things done

- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Questions

1. Should I delete the package in stable as well? In that case, can somebody add the "stable-backport" label to this PR? (I assume this would cherry-pick cleanly)
2. Under which section should I add an entry in the release notes? I don't see a "breaking change" or "package removal" section here: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md
3. If we backport this to stable, should this also be added to the 23.11 release notes?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/278100
base-commit: f1b28a69e1fe9552dd238a78586f76b3a89463a2
