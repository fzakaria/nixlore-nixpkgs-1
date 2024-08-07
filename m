From: "youwen5" <youwen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_signal-desktop_(aarch64)_7.5.1_=E2=86=92_7.18.0?=
Date: Wed, 07 Aug 2024 10:49:25 +0000
Message-ID: <332971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332971
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: signal-desktop
- Latest released version: 7.18.0

- Current version on the unstable channel: 7.5.1
- Current version on the stable/release channel: 7.5.1

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@eclairevoyant
@Mic92
@equirosa
@urandom2
@bkchr
@teutat3s

-----

Note for maintainers: Please tag this issue in your PR.

---

Sorry, new to all this, but signal-desktop seems to be severely out of date to the point that it refuses to send messages on aarch64-linux, while it's fine on x86-64-linux. Here's what [hydra shows](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.signal-desktop.aarch64-linux). Appears that the repo that the aarch64 build currently pulls binaries from hasn't built anything newer than 7.5.1.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332971
