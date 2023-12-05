From: "iurisilvio" <iurisilvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python uritemplate doesn't depend on simplejson
Date: Tue, 05 Dec 2023 12:32:26 +0000
Message-ID: <272251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272251
X-GitHub-Login: iurisilvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

The uritemplate python module install simplejson, but the lib doesn't depend on it.

https://github.com/NixOS/nixpkgs/blob/91050ea1e57e50388fa87a3302ba12d188ef723a/pkgs/development/python-modules/uritemplate/default.nix#L4

Looking for the history, in the past it had this dependency in v0.6, but it is almost 10 years old now.

### Expected behavior
A clear and concise description of what you expected to happen.

Do not install simplejson, it is an old compatibility layer and it slightly change behavior of some libs, like `requests`.

### Notify maintainers

@fabaff

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272251
