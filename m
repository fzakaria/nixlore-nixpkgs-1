From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Removal of outdated / unused labels
Date: Wed, 25 Jun 2025 16:01:20 +0000
Message-ID: <419944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419944
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to propose to remove the following labels:

- [x] [`1.severity: mass-darwin-rebuild`](https://github.com/NixOS/nixpkgs/labels/1.severity%3A%20mass-darwin-rebuild) and [`1.severity: mass-rebuild`](https://github.com/NixOS/nixpkgs/labels/1.severity%3A%20mass-rebuild). Those are replaced by `10.rebuild-xxx` and are used very inconsistently.
- [x] [`11.by: nixpkgs-member`](https://github.com/NixOS/nixpkgs/labels/11.by%3A%20nixpkgs-member). It doesn't have a description, doesn't seem to be used often and... is it really important? If the membership status of the author *is* important, we can automate the label instead.
- [x] [`2.status: duplicate`](https://github.com/NixOS/nixpkgs/labels/2.status%3A%20duplicate). Not used much, but when it is... it seems to be built on a false premise: "duplicate" is a reason to *close* a PR. Once it's closed, a label is not really of much value anymore, because people are mostly interested in open PRs/issues. For issues, GitHub has a feature "close as duplicate" now, which is strictly superior, because it allows linking the duplicate.
- [x] [`2.status: fix-in-staging`](https://github.com/NixOS/nixpkgs/labels/2.status%3A%20fix-in-staging) is solved via nixpkgs-pr-tracker nowadays. It *could* be useful for issues, but nobody is going to keep that up2date anyway. Largely unused.
- [x] [`2.status: invalid`](https://github.com/NixOS/nixpkgs/labels/2.status%3A%20invalid) also a "reason to close", not a "I want to find these". Not useful. *Invalid!*.
- [x] [`2.status: wontfix`](https://github.com/NixOS/nixpkgs/labels/2.status%3A%20wontfix) same.
- [x] [`2.status: work-in-progress`](https://github.com/NixOS/nixpkgs/labels/2.status%3A%20work-in-progress) - this one is actually used a bit, but I don't understand why: This is what GitHub's "draft" feature is for!
- [x] [`5.scope: tracked`](https://github.com/NixOS/nixpkgs/labels/5.scope%3A%20tracked). This is only used for issues - and this can be better expressed by "parent relationships" with GitHub features now.
- [x] All the old marvin labels (awaiting_xxx, needs_xxx, [`marvin`](https://github.com/NixOS/nixpkgs/labels/marvin)) - why keep them around if they are not to be used? Who cares about whether an already merged PR "needed a merger" at some point? Also they are a source of confusion, because ppl *still use them*, despite the description saying otherwise.
- [x] [`merge-queue`](https://github.com/NixOS/nixpkgs/labels/merge-queue) used 7 times, I don't think it is anymore.
- [x] [`unresolved_build_failure`](https://github.com/NixOS/nixpkgs/labels/unresolved_build_failure) seems to have been created ad-hoc, doesn't match any of our other labels, only used 5 times overall.

---

Those seem to be fairly recent, but still unused:

- [x] [`8.has: maintainer-list (others update)`](https://github.com/NixOS/nixpkgs/labels/8.has%3A%20maintainer-list%20(others%20update))
- [x] [`8.has: maintainer-list (self update)`](https://github.com/NixOS/nixpkgs/labels/8.has%3A%20maintainer-list%20(self%20update))

If those are deemed important, they must be automated - otherwise they will be useless.

---

- [x] Should we move the [`significant`](https://github.com/NixOS/nixpkgs/labels/significant) to category `1.severity`?

---

cc @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419944
