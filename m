From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] cargo-tauri: 2.2.1 -> 2.2.2
Date: Fri, 17 Jan 2025 18:56:13 +0000
Message-ID: <374071.c2599004756@nixpkgs.nixlore.dev>
In-Reply-To: <374071@nixpkgs.nixlore.dev>
References: <374071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374071#issuecomment-2599004756
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374071`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gale
- surrealist

  :white_check_mark: 13 packages built:

- alcom
- alexandria
- cargo-tauri
- cargo-tauri_1
- en-croissant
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

- gale
- surrealist

  :white_check_mark: 8 packages built:

- cargo-tauri
- cargo-tauri_1
- en-croissant
- gitbutler
- insulator2
- mouse-actions-gui
- pot
- wealthfolio

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- alcom
- insulator2

  :x: 1 package failed to build:

- en-croissant

  :white_check_mark: 5 packages built:

- cargo-tauri
- cargo-tauri_1
- gitbutler
- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- alcom
- insulator2

  :x: 1 package failed to build:

- en-croissant

  :white_check_mark: 5 packages built:

- cargo-tauri
- cargo-tauri_1
- gitbutler
- modrinth-app
- modrinth-app-unwrapped

---

The gitbutler build seemed to be flaky for me, succeeded now.

gale and surrealist seem to be broken already.

en-croissant shows some networking issues in tests, I assume it's a sandbox issue for me.

LGTM.
