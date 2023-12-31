From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Sun, 31 Dec 2023 11:44:29 +0000
Message-ID: <277898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds initrd/stage1 support to the acpid module. Also pretty much a complete refactor.

## Things done

Tested stage1 and stage2 support in personal configurations using `powerEventCommands` and `handlers`.

##### (self) Reviewed points

- [x] changes are backward compatible
- [x] (N/A) removed options are declared with `mkRemovedOptionModule`
- [x] (N/A) changes that are not backward compatible are documented in release notes
- [x] (N/A) module tests succeed on ARCHITECTURE
- [x] options types are appropriate
- [x] options description is set
- [x] options example is provided
- [x] documentation affected by the changes is updated

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/277898
base-commit: af7115b019ded868d4dc7dda781d18c7aa307367
