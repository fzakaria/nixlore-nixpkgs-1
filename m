From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syslinux timeout behavior / documentation is incorrect
Date: Sun, 14 Jul 2024 14:14:32 +0000
Message-ID: <327122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327122
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

(Sorry for accidental submission.)

[My PR](https://github.com/NixOS/nixpkgs/pull/207290) made the syslinux boot timeout behavior and documentation incorrect.

https://github.com/NixOS/nixpkgs/pull/207290 should probably be reverted (or possibly just `s/35996/0/').

See also: https://github.com/NixOS/nixpkgs/issues/207289#issuecomment-2224784083

Should be an easy PR, will work on in the next few days if nobody beats me to it.

### Notify maintainers

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327122
