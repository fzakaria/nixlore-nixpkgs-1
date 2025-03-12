From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kitty: 0.39.1->0.40.0
Date: Wed, 12 Mar 2025 03:46:11 +0000
Message-ID: <388182.c2716349600@nixpkgs.nixlore.dev>
In-Reply-To: <388182@nixpkgs.nixlore.dev>
References: <388182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388182#issuecomment-2716349600
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 388182`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
```bash
test_fallback_font_not_last_resort (kitty_tests.fonts.Rendering.test_fallback_font_not_last_resort) ... FAIL
test_font_rendering (kitty_tests.fonts.Rendering.test_font_rendering) ... make: *** [Makefile:16: test] Segmentation fault: 11
```
