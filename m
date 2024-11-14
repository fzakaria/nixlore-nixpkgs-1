From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Thu, 14 Nov 2024 07:15:28 +0000
Message-ID: <346277.c2475587081@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#issuecomment-2475587081
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 346277`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- cinny-desktop

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- alcom
- alexandria
- gitbutler

  :white_check_mark: 12 packages built:

- cargo-tauri
- cargo-tauri_1
- en-croissant
- gale
- insulator2
- modrinth-app
- modrinth-app-unwrapped
- mouse-actions-gui
- pot
- surrealist
- treedome
- wealthfolio

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- alcom
- cinny-desktop
- modrinth-app
- modrinth-app-unwrapped

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 8 packages failed to build:

- en-croissant
- gale
- gitbutler
- insulator2
- mouse-actions-gui
- pot
- surrealist
- wealthfolio

  :white_check_mark: 2 packages built:

- cargo-tauri
- cargo-tauri_1

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- alcom
- alexandria
- cinny-desktop
- insulator2

  :x: 3 packages failed to build:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped

  :white_check_mark: 3 packages built:

- cargo-tauri
- cargo-tauri_1
- en-croissant

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- alcom
- alexandria
- cinny-desktop
- insulator2

  :x: 1 package failed to build:

- gitbutler

  :white_check_mark: 5 packages built:

- cargo-tauri
- cargo-tauri_1
- en-croissant
- modrinth-app
- modrinth-app-unwrapped

build logs: https://gist.github.com/Scrumplex/d4a1f8bd2137be55c730247a79906378
