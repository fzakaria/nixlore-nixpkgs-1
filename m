From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package r8125 should not be marked broken
Date: Thu, 27 Jun 2024 09:04:08 +0000
Message-ID: <322855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322855
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the package r8125 is marked as broken because "r8125 has been integrated into the kernel as of v5.9.1". The problem I'm facing is that the module integrated into the kernel is causing issues that the separate r8125 package isn't. For example, sometimes during heavy load I'm getting errors like this one `[48338.252937] r8169 0000:01:00.0 enp1s0: NETDEV WATCHDOG: CPU: 4: transmit queue 0 timed out 5863 ms`.

It's possible to allow building broken packages but I'd prefer if this package wasn't marked as broken at all.

@peelz

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322855
