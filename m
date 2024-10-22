From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: Clamav real-time protection OnAccessScan
Date: Tue, 22 Oct 2024 09:34:15 +0000
Message-ID: <350437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350437
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://wiki.archlinux.org/title/ClamAV#Enabling_real-time_protection_OnAccessScan

On-access scanning is the real-time protection daemon which will scan the file while reading, writing or executing it. It can be configured to either notify on detection or prevent/block on detection.

The binary `clamonacc` is already in package `clamav` but the module to enable real-time protection OnAccessScan is missing


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350437
