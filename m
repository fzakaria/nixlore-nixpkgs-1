From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Sun, 16 Mar 2025 11:28:17 +0000
Message-ID: <390150.c2727342929@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#issuecomment-2727342929
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390150 --skip-package-regex collabora-online`

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- craftos-pc
- ioq3-scion
- ioquake3
- litebrowser
- mumble
- murmur
- poco
- poco.dev
- pothos
- projectm-sdl-cpp
- quake3demo
- sanjuuni
- vscode-extensions.jackmacwindows.craftos-pc

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- litebrowser
- sanjuuni

  :x: 1 package failed to build:

- projectm-sdl-cpp

  :white_check_mark: 2 packages built:

- poco
- poco.dev

## Some notes:

on Darwin: `projectm-sdl-cpp` fails with the same error without this pull request, so nothing I can do there.
I have skipped building `collabora-online` and it's dependencies (`libreoffice`) because my builder is just not strong enough. Also they are still broken, on unstable anyway.
