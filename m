From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slimevr-server: fix OSC support
Date: Tue, 07 Jan 2025 04:19:14 +0000
Message-ID: <371677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371677
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #371329.

See https://github.com/SlimeVR/SlimeVR-Server/pull/1133 for why SlimeVR currently uses an older JavaOSC version.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/371677
base-commit: 66ca9869c7588aaf8077e454674877c382b91451
