From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] descent3-unwrapped: 1.5.0-beta-unstable-2025-03-11 -> 1.5.0-beta-unstable-2025-03-22
Date: Mon, 24 Mar 2025 14:06:54 +0000
Message-ID: <392502.r2710521795@nixpkgs.nixlore.dev>
In-Reply-To: <392502@nixpkgs.nixlore.dev>
References: <392502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392502#pullrequestreview-2710521795
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## Reviewed points

I tested this PR on NixOS 24.11 (`x86_64-linux`), and everything seemed to work fine. Things checked:

- `nix-build -A descent3-unwrapped.tests` succeeds.
- I was able to start a single player game on the Pilot Training mission.
- I was able to beat Descent 3: Retribution level 8 and level 16 in single player.
- I was able to beat Descent 3: Mercenary level 7 in single player.
- I was able to start a single player game on the Stone Cutter mission.
- I was able to host a dedicated anarchy server, and I was able to connect to that server with a single client.
- The `descent3` package works fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- descent3
- descent3-unwrapped

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
