From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] anki: add withAddons
Date: Sun, 04 May 2025 04:22:20 +0000
Message-ID: <404045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for managing Anki add-ons with Nix. Add-ons are built with `anki-utils.buildAnkiAddon` and installed using `anki.withAddons`. The PR comes with a few add-ons pre-packaged under `ankiAddons`. Each add-on can also be configured using `<add-on>.withConfig`. A default add-on is always installed when `anki.withAddons` is used. The default add-on makes Anki work better with Nix managed add-ons.

This PR does not apply to `anki-bin`, because a small patch is needed to allow changing the add-ons directory.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404045
base-commit: bc36e84714ea1ca2f48dd9a5ba75371761531409
