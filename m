From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] foundationdb: make operational on nixos
Date: Mon, 03 Feb 2025 12:45:02 +0000
Message-ID: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make foundationdb usable/operational

This is a WIP PR:

- [x] update the foundationdb package to the latest release
- [I/P] fix foundationdb so it is not segfaulting
- [x] add NixOS test for foundationdb
- [x] fix NixOS foundationdb module

See #319537 and #378888

cc @PaulGrandperrin @lostnet @thoughtpolice

## Things done

WIP, will update when finished

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379091
base-commit: b206e7066a38ec430f1de2fe0f26b3979fddc430
