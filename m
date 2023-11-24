From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking Issue] bcachefs in NixOS
Date: Fri, 24 Nov 2023 07:28:13 +0000
Message-ID: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## BCACHEFS

I assume over the next couple of months there's going be massive changes in bcachefs, especially from the tooling side.

After my recent PR, there we're a few regressions, and I would like to try and mitigate that again.

- [ ] write tests for by-uuid symlinks
- [ ] write tests for /dev/sdax
- [ ] write tests for labels
- [ ] write tests for snapshots
- [ ] tests for fsck
- [ ] systemdStage1

@Madouura @RaitoBezarius @Kloenk @pedrohlc @davidak @chayleaf 
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269580
