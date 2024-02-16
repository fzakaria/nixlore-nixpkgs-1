From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qownnotes: 24.2.0 -> 24.2.3
Date: Fri, 16 Feb 2024 12:10:54 +0000
Message-ID: <289264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289264
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

### 24.2.3
- support was added for the **QOwnNotes Web Companion browser extension**
  to also allow deleting of bookmarks in the current note
  (for [#57](https://github.com/qownnotes/web-companion/issues/57))
- it was made sure, that the first password field gets the focus in password
  dialogs, if the tab order doesn't work properly

### 24.2.2
- the spellchecker is now correctly turned off in inline code blocks, when there are more of one
  in one line (for [#2955](https://github.com/pbek/QOwnNotes/issues/2955), thank you, @Waqar144)
- added more Croatian, Korean, Swedish, Dutch, Italian translation (thank you
  milotype, venusgirl, dzenan, stephanp, gryp2)
- a new release of the **QOwnNotes Web Companion browser extension** 2024.2.4 was released
  - the minimum height of the popup was raised to 300px to allow
    dialogs to be shown fully if there is little content
  - now only a delete button is shown in the bookmarks list if the bookmark
    can be deleted (for [#57](https://github.com/qownnotes/web-companion/issues/57))
  - fixed a problem where links without name couldn't be opened when the link directly was clicked
  - there now is a new private mode switch, that allows opening bookmarks in
    a private window (for [#58](https://github.com/qownnotes/web-companion/issues/58))

### 24.2.1
- support was added for the new **QOwnNotes Web Companion browser extension** 2024.2.2
  to allow deleting of bookmarks (for [#57](https://github.com/qownnotes/web-companion/issues/57))
- added more Croatian, Arabic translation (thank you milotype, noureddin)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/289264
base-commit: df0b4c1bd3cac7657c0da724405b7a69993c2aec
