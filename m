From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mediathekview: build from source
Date: Tue, 23 Apr 2024 13:52:58 +0000
Message-ID: <306292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306292
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Rewrote to build from source
- Added .desktop item
- Fix dependencies (`libnotify`, `libXxf86vm`, `libglvnd`)
- Adding missing java parameters

## Things done

Built and execution successfully and is usable.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/306292
base-commit: 5bc228bd92e8e1e503f5f6ee873a7c4348af27ba
