From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lazysql version` shows "dev" even though the version is "0.3.0"
Date: Mon, 04 Nov 2024 09:03:08 +0000
Message-ID: <353608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353608
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`lazysql version` shows "dev" even though the nixpkgs version is a released one, "0.3.0" at the moment.
/nix/store/r838ikdq3hv5sv51y8arijxvivdb0g3s-lazysql-0.3.0/bin/lazysql

### Steps To Reproduce
```
$ lazysql version
dev
```
### Expected behavior
```
$ lazysql version
0.3.0
```
### Notify maintainers

cc @kanielrkirby

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353608
