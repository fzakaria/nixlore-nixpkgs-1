From: "mgdelacroix" <mgdelacroix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] livekit: 1.5.1 -> 1.5.2
Date: Fri, 22 Dec 2023 12:20:01 +0000
Message-ID: <276040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276040
X-GitHub-Login: mgdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Updates livekit to `v1.5.2`. [Changelog available here](https://github.com/livekit/livekit/releases/tag/v1.5.2)

## Things done
- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/276040
base-commit: 264102ace7db13bf3450d7ac29b204bf0ff0c97d
