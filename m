From: "itzwam" <itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: Fetch Flake's default configurationName (Hostname) from targetHost
Date: Thu, 25 Jan 2024 00:50:00 +0000
Message-ID: <283634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283634
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Fetch Flake's default configurationName from targetHost instead of host running nixos-rebuild

## Things done

Changed Hostname detection mechanism

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- [x]  Tested manually on local system
- [x]  Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

I Created this PR outside of github.dev cuz the previous one seems borken

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283634
base-commit: 02c5a9319fd2dfb1a0f31597fc082c390edc6e02
