From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] yafc-ce: init at 2.0.0
Date: Fri, 25 Oct 2024 09:16:23 +0000
Message-ID: <351128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351128
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Advances Factorio calculator with mod support. Community Edition of YAFC.
>
> https://github.com/shpaass/yafc-ce

Simple GUI program to calculate recipes in the game Factorio, supporting recursive/circular recipes and mods. This is the Community Edition, which was started as a fork due to upstream inactivity. Supports Factorio 2.0.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (using `boot.binfmt.emulatedSystems` on an x86_64-linux host)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable (The package does contain DotNet tests, but I'm not sure how to run them. I've added a reference to the `testProjectFile` attribute, and `nugetDeps` includes test deps, so I assume it's run during the build?)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I've tried to test the `aarch64-linux` build using `boot.binfmt.emulatedSystems`, but the second windows after opening a project never showed up. Seems like it might have been an issue with qemu, but I'm not sure. Any way I can test this?

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/351128
base-commit: e8c9bc6f0230700f20aec0e0109d93e97a92f0f5
