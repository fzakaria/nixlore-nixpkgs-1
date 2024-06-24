From: "sdaqo" <sdaqo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_memento_1.2.2_=E2=86=92_1.4.0?=
Date: Mon, 24 Jun 2024 12:58:24 +0000
Message-ID: <322167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322167
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: memento
- Latest released version: 1.4.0
- Current version on the unstable channel: 1.2.2
- Current version on the stable/release channel:  1.2.2
-  [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

1.2.2 does not work on unstable because of incompatibility with mpv 0.38.0 see: https://github.com/ripose-jp/Memento/commit/b5aa03d60b38a74274f211bba4dfd949e6db340d

Also needs an update to qt6 see: https://github.com/ripose-jp/Memento/commit/afea4019a6a1c6bb5daa153490ecfa3ce9494a97

**Notify maintainers**
@teto

-----

Note for maintainers: Please tag this issue in your PR.

---


Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322167
