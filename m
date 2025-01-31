From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.networking.networkd.bond: drop from channel blockers
Date: Fri, 31 Jan 2025 11:15:51 +0000
Message-ID: <378253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378253
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Hydra it often gets stuck and needs multiple restarts, e.g.:
- https://hydra.nixos.org/build/287396829#tabs-buildsteps
- https://hydra.nixos.org/build/287252282#tabs-buildsteps

I looked at some and the machine didn't look overloaded or something.

Unfortunately this test has no `.meta.maintainers` either...
Of course, I'll be happy if someone fixes the flakiness instead (and adopts the test).

_The usual checklist doesn't really apply here._

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378253
base-commit: 2592a2fd8012f61e176477ef218ecdb3234cc9d0
