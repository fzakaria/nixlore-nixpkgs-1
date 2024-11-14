From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cargo-tauri: 1.7.1-unstable-2024-08-16 -> 2.1.0
Date: Thu, 14 Nov 2024 01:54:47 +0000
Message-ID: <346277.c2475198115@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277#issuecomment-2475198115
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 346277`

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

modrinth-app fails on x86_64-darwin due to an existing build failure of `turbo`. gitbutler fails for the same reason as above
