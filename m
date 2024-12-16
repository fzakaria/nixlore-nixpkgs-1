From: "f0rdprefect" <f0rdprefect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeplane should install a .desktop file in XDG-DATA-DIRS folder
Date: Mon, 16 Dec 2024 14:57:33 +0000
Message-ID: <365622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365622
X-GitHub-Login: f0rdprefect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When trying to launch `freeplane` from graphical launcher it is not found, because there is no .desktop file created.

## Steps To Reproduce

1. include `freeplane` in system or home-manager config
1. invoke graphical app launcher (e.g. rofi)
1. search for `freeplane`


## Expected behavior

`freeplane` is found

## Actual behavior

No match

## Notify maintainers

@charles-dyfis-net 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365622
