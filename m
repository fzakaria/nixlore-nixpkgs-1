From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] cargo-tauri: 2.4.0 -> 2.4.1
Date: Sun, 06 Apr 2025 09:10:34 +0000
Message-ID: <395869.c2781321892@nixpkgs.nixlore.dev>
In-Reply-To: <395869@nixpkgs.nixlore.dev>
References: <395869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395869#issuecomment-2781321892
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395869`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- surrealist

  :white_check_mark: 15 packages built:

- alcom
- alexandria
- cargo-tauri
- cargo-tauri_1
- cinny-desktop
- en-croissant
- gale
- gitbutler
- insulator2
- modrinth-app
- modrinth-app-unwrapped
- mouse-actions-gui
- pot
- treedome
- wealthfolio

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- alcom
- modrinth-app
- modrinth-app-unwrapped

  :x: 2 packages failed to build:

- gitbutler
- surrealist

  :white_check_mark: 9 packages built:

- cargo-tauri
- cargo-tauri_1
- cinny-desktop
- en-croissant
- gale
- insulator2
- mouse-actions-gui
- pot
- wealthfolio

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- alcom
- insulator2

  :x: 2 packages failed to build:

- cinny-desktop
- gitbutler

  :white_check_mark: 5 packages built:

- cargo-tauri
- cargo-tauri_1
- en-croissant
- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- alcom
- insulator2

  :x: 2 packages failed to build:

- cinny-desktop
- gitbutler

  :white_check_mark: 5 packages built:

- cargo-tauri
- cargo-tauri_1
- en-croissant
- modrinth-app
- modrinth-app-unwrapped

---

surrealist is already broken on the release branch.

gitbutler builds timed out on the community builder.

cinny-desktop is already broken on darwin on the release branch.
