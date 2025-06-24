From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-24.11] libxmp: 4.6.0 -> 4.6.3; cleanup
Date: Tue, 24 Jun 2025 13:57:41 +0000
Message-ID: <419035.c3000618016@nixpkgs.nixlore.dev>
In-Reply-To: <419035@nixpkgs.nixlore.dev>
References: <419035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419035#issuecomment-3000618016
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ut1999 failure is just because it requires an unfree binary be retrieved via nix-prefetch-url.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 419035 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15852382877

---
### `x86_64-linux` (sandbox = true)

  :x: 1 package failed to build:

- ut1999

  :white_check_mark: 11 packages built:

- easyrpg-player
- ironwail
- libretro.easyrpg
- libxmp
- libxmp.dev
- libxmp.man
- openarena
- quakespasm
- retroarchFull
- woof-doom
- xmp

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- ut1999

  :white_check_mark: 11 packages built:

- easyrpg-player
- ironwail
- libretro.easyrpg
- libxmp
- libxmp.dev
- libxmp.man
- openarena
- quakespasm
- retroarchFull
- woof-doom
- xmp

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ut1999

  :white_check_mark: 6 packages built:

- easyrpg-player
- libxmp
- libxmp.dev
- libxmp.man
- quakespasm
- xmp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- easyrpg-player
- libxmp
- libxmp.dev
- libxmp.man
- quakespasm
- xmp
