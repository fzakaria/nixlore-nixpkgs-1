From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: system.autoUpgrade.timerConfig
Date: Fri, 03 Jan 2025 19:20:09 +0000
Message-ID: <370702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370702
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Should be fairly trivial to implement, but I'm opening up an issue just to track others' consensus.

For example, the NixOS option `services.restic.backups.<name>.timerConfig` allows for fine-grained SystemD timer configuration.

This attrset is useful, for example, to set `WakeSystem=true`, to ensure that a nightly backup happens when a computer is otherwise suspended.

---
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370702
