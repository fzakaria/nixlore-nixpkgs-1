From: "ornicar" <ornicar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fishnet: 2.7.1 -> 2.9.3
Date: Mon, 12 Aug 2024 19:41:40 +0000
Message-ID: <334214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334214
X-GitHub-Login: ornicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fishnet now uses 2 NNUE files.
The `postBuild` hook is now superfluous, I removed it.

In my [previous attempt](https://github.com/NixOS/nixpkgs/pull/330860) I used pre-compiled binaries, but here I sticked to compilation from sources instead.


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
GitHub: https://github.com/NixOS/nixpkgs/pull/334214
base-commit: 6f0fa657078836d1ba7e358262edff6381254fc9
