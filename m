From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: remove with lib from meta
Date: Tue, 07 Jan 2025 17:33:57 +0000
Message-ID: <371862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371862
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Tracking description
Remove with lib from meta sections is a common nitpick that comes into reviews. `with` is a useful feature but it's overuse can often some silent eval issues that otherwise would be mostly caught with static analysis.

While experimenting with removing it treewide retroactively, I created https://github.com/NixOS/nixpkgs/pull/371665 which is too big to merged in one go so this issue was created to track the dismembering of that big PR into smaller human reviewable PRs.

The whole effort can be separated in the following stages:

- [ ] Add a CI workflow to find common issues around this. https://github.com/NixOS/nixpkgs-vet/pull/142
- [ ] Retroactively migrate the whole repository in small increments using the chungus PR as a starting point.

#### Reference Issue(s)/PR(s)

- ...

### Follow-up issues/notes

#### Additional context
Add any other context about the problem here.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371862
