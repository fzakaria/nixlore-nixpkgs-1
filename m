From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove deprecated option `services.xserver.windowManager.exwm.enableDefaultConfig`
Date: Thu, 13 Jun 2024 10:42:45 +0000
Message-ID: <319541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319541
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default EXWM configuration has been deprecated upstream. See https://github.com/emacs-exwm/exwm/commit/382bdd899c818d5019b53093c5d8eee332203e73

`services.xserver.windowManager.exwm.enableDefaultConfig` should thus probably be deprecated too.

### Notify maintainers
Not sure who I should be mentioning here. Thanks!

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319541
