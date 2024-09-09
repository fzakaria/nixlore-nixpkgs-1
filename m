From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modifypatch: init
Date: Mon, 09 Sep 2024 18:51:22 +0000
Message-ID: <340845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340845
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modifypatch` enables manipulating patch files like `fetchpatch` does, but without fetching a patch over the network: prefixes can be removed or modified from each path in the patch, files can be filtered with include or exclude glob lists, and patches can be reverted/inverted.

This will be a companion to `applyPatches`.

A new helper function, `modifypatchscript`, is added to share code between the two implementations without modifying the hashes of files built by `fetchpatch`.

### TODO

- [ ] Design review: confirm with maintainers that the design is approved (so I don't waste time writing docs and tests that have to be rewritten)
- [ ] Documentation
- [ ] Tests (other than `fetchpatch` tests)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340845
base-commit: 6af888f4c32ff8e7804d591b76bcd86fb04f4560
