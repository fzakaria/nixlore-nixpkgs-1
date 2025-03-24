From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] turbo: 2.3.3 -> 2.4.2
Date: Mon, 24 Mar 2025 21:17:39 +0000
Message-ID: <386716.c2749420127@nixpkgs.nixlore.dev>
In-Reply-To: <386716@nixpkgs.nixlore.dev>
References: <386716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386716#issuecomment-2749420127
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 386716`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped
- turbo
- turbo-unwrapped

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- modrinth-app
- modrinth-app-unwrapped

  :x: 1 package failed to build:

- gitbutler

  :white_check_mark: 2 packages built:

- turbo
- turbo-unwrapped

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- gitbutler
- modrinth-app
- modrinth-app-unwrapped

  :white_check_mark: 2 packages built:

- turbo
- turbo-unwrapped

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gitbutler

  :white_check_mark: 4 packages built:

- modrinth-app
- modrinth-app-unwrapped
- turbo
- turbo-unwrapped

---

The builds for the reverse deps timed out on the community-builder...

~~Should be good, imho.~~ Edit: I can't really make a judgement here, no clue about turbo, either.
