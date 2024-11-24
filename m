From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot use `desktopToDarwinBundle` with `libicns`
Date: Sun, 24 Nov 2024 14:18:30 +0000
Message-ID: <358719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358719
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `darwinMinVersionHook "10.13"` added, the cli interface of `icnsutil` is changed, causing

https://github.com/NixOS/nixpkgs/blob/10c475aeb9d30451786d9d4319b4861dce7febca/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh#L192-L197

to be an invalid invocation.

An example of failure: https://logs.ofborg.org/?key=nixos/nixpkgs.356629&attempt_id=7b8665be-9766-4f1f-8013-d48f86c537c4

## Notify maintainers

@NixOS/darwin-core

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358719
