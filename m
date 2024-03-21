From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: test for nix-env regressions
Date: Thu, 21 Mar 2024 05:54:14 +0000
Message-ID: <297629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297629
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env has a reputation for being unreliable, but i would contend that this is not the fault of nix-env, but instead is the result of three factors:
1. there are a few pieces of metadata that are vitaly important to the operation of nix-env, but almost entirely irrelevant everywhere else
2. there is no automated testing done on any of this data
3. there is very little manual testing of nix-env

point 2 is definitely something that can be addressed.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297629
