From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] descent3-unwrapped: 1.5.0-beta-unstable-2025-03-22 -> 1.5.0-beta-unstable-2025-03-25
Date: Fri, 04 Apr 2025 11:23:49 +0000
Message-ID: <395884.r2742668038@nixpkgs.nixlore.dev>
In-Reply-To: <395884@nixpkgs.nixlore.dev>
References: <395884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395884#pullrequestreview-2742668038
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## Reviewed points

I tested this PR on NixOS 24.11 (`x86_64-linux`), and everything seemed to work fine. Things checked:

- `nix-build -A descent3-unwrapped.tests` succeeds.
- I was able to start a single player game on the Pilot Training mission.
- I was able to beat Descent 3: Retribution level 1 in single player.
- I was able to beat Descent 3: Mercenary level 1 in single player.
- I was able to start a single player game on the Tri-Pod mission.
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
