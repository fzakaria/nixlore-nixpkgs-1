From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] cargo-tauri: 2.3.1 -> 2.4.0
Date: Mon, 24 Mar 2025 20:29:55 +0000
Message-ID: <392669.c2749321415@nixpkgs.nixlore.dev>
In-Reply-To: <392669@nixpkgs.nixlore.dev>
References: <392669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392669#issuecomment-2749321415
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 392669`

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

  :x: 1 package failed to build:

- surrealist

  :white_check_mark: 10 packages built:

- cargo-tauri
- cargo-tauri_1
- cinny-desktop
- en-croissant
- gale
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

  :x: 3 packages failed to build:

- cinny-desktop
- en-croissant
- gitbutler

  :white_check_mark: 4 packages built:

- cargo-tauri
- cargo-tauri_1
- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- alcom
- insulator2

  :x: 2 packages failed to build:

- cinny-desktop
- en-croissant

  :white_check_mark: 5 packages built:

- cargo-tauri
- cargo-tauri_1
- gitbutler
- modrinth-app
- modrinth-app-unwrapped

---

The failures look like they are either already present on stable or are caused by the darwin sandbox that was turned on here.
