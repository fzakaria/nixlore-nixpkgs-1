From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "gnmic version" is incorrect
Date: Wed, 27 Nov 2024 10:27:14 +0000
Message-ID: <359543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359543
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Running `gnmic version` does not return anything useful:
```
$ ./result/bin/gnmic version
version : dev
 commit : none
   date : unknown
 gitURL : 
   docs : https://gnmic.openconfig.net
```

## Steps To Reproduce

Steps to reproduce the behavior:

```
nix build github:NixOS/nixpkgs/nixos-unstable#gnmic
./result/bin/gnmic version
```

## Expected behavior

It should print the version of gnmic. Ideally the commit and date too, but that might be a bit more tricky.

It seems those flags should do that, but they apparently don't: https://github.com/NixOS/nixpkgs/blob/4633a7c72337ea8fd23a4f2ba3972865e3ec685d/pkgs/by-name/gn/gnmic/package.nix#L24

Upstream code: https://github.com/openconfig/gnmic/blob/main/pkg/app/version.go

## Notify maintainers

@vincentbernat 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359543
