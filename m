From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Link to breaking changes Discourse thread in PR template
Date: Sun, 11 May 2025 16:29:04 +0000
Message-ID: <406213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406213
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in [the Discourse thread about the recent breaking change to PAM configuration](https://discourse.nixos.org/t/re-recent-breaking-changes-lockscreen-pam/63719/28?u=keysmashes), I think it would be a good idea to include a link to [the breaking changes announcement thread on Discourse](https://discourse.nixos.org/t/17574) in the PR template checklist.

That thread seems extremely valuable to me, since (unlike the release notes here on GitHub) you can subscribe to it and be notified about breaking changes automatically. However, it's not particularly widely-used: it saw 4 posts so far this year (which we are 35% of the way through), 32 posts last year, and 24 posts in 2023, which is pretty clearly far behind the number of breaking changes included in the release notes (at time of writing, 114 bulletpoints under "Backward Incompatibilities" in the [Nixpkgs 25.05 release notes](https://github.com/NixOS/nixpkgs/blob/c5427604c76fa5a4bf33f113fe54e4a3f64e1e8d/doc/release-notes/rl-2505.section.md), and 63 in the [NixOS 25.05 release notes](https://github.com/NixOS/nixpkgs/blob/c5427604c76fa5a4bf33f113fe54e4a3f64e1e8d/nixos/doc/manual/release-notes/rl-2505.section.md)). This limits its utility.

Perhaps the thread will be uselessly noisy if every breaking change is posted there. On the other hand, perhaps it will become more useful with a more comprehensive view of breaking changes. Perhaps it will reveal that some things marked as breaking changes are in fact not: for example, "GIMP 3.0 available as `gimp3`" doesn't strike me as breaking. Maybe we will decide that some things, like "`xdragon` package has been renamed to `dragon-drop`", may not need posting (since `warnOnInstantiate` or `throw` in `pkgs/top-level/aliases.nix` will notify the affected users directly). It's quite hard to suggest strict guidelines up-front; I think it will be quite useful to just try nudging people towards posting there and watching what happens. We can always remove the link if it makes things worse.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406213
base-commit: 7abbb800afcf84a637aa2cffc7b410e174e65f29
