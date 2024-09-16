From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: some systemd options are too strict
Date: Mon, 16 Sep 2024 15:46:06 +0000
Message-ID: <342337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342337
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For example, systemd.services.NAME.serviceConfig.ReadWritePaths doesn't
support "-" or "+" qualifiers, unlike upstream systemd (see `man systemd.exec`).

### Expected behavior
NixOS systemd options should allow everything that upstream allows.

### Additional context
I tried to fix the issue myself but got lost in the abstractions :-)

### Notify maintainers
@NixOS/systemd 

### Metadata
NixOS 24.05

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342337
