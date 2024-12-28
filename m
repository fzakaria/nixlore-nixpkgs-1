From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_pymatting_1.1.10_=E2=86=92_1.1.13?=
Date: Sat, 28 Dec 2024 22:41:16 +0000
Message-ID: <368942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368942
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package Information

- Package name: pymatting
- Latest released version: 1.1.13
- Current version on the unstable channel: 1.1.10
- Current version on the stable/release channel:

Need at least 1.1.11 for numpy compatibility, 1.1.10 no longer works because of the `bool8` -> `bool` renaming. Note the developer haven't tagged anything after 1.1.10, but according to the changelog file, the latest version is 1.1.13.

## Checklist

- [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

## Notify maintainers

@blaggacao

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368942
