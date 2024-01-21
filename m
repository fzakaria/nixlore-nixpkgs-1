From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: libselinux 3.3 -> 3.6
Date: Sun, 21 Jan 2024 04:55:36 +0000
Message-ID: <282483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282483
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: libselinux
- Latest released version: 3.6
- Current version on the unstable channel: 3.3
- Current version on the stable/release channel: 3.3
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

I tried to contribute the update myself but in 3.5 they swapped from using setup.py to using pip and I can't work out how to wrangle the build so that it'll actually find its dependencies any more.

Starting in 3.4, it requires pcre2 instead of pcre, as well, but I figured that one out.

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282483
