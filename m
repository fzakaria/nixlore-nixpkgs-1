From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discuss how many versions of Kernel flavors to keep
Date: Wed, 02 Oct 2024 22:18:45 +0000
Message-ID: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was originally triggered by https://github.com/NixOS/nixpkgs/pull/343751#issuecomment-2368674323

`linux_5_4_hardened` was broken and the question is basically whether we even need numerous Linux hardened versions. There aren't many users anyways (if any given that nobody complained when the update script was broken and there weren't updates for months).

The idea is to drop all except latest and last longterm kernel.

Upon writing this, I'm wondering if we want to do the same for other variants such as rt kernels.

cc @alyssais @emilazy @fabianhjr @k900

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346018
