From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fail2ban: unable to set options under [DEFAULT] jail
Date: Tue, 02 Jan 2024 11:49:10 +0000
Message-ID: <278260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278260
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In 23.11, fail2ban moved away from `daemonConfig` and to an attribute set in `daemonSettings`. We can now no longer configure the following:
```
[DEFAULT]
dbpurgeage = 2w
```
### Notify maintainers
@edolstra @lovek323

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278260
