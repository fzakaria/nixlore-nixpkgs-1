From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] descent3-unwrapped: 1.5.0-beta-unstable-2025-06-03 -> 1.5.0-beta-unstable-2025-06-15
Date: Wed, 25 Jun 2025 19:26:59 +0000
Message-ID: <419157.r2959396247@nixpkgs.nixlore.dev>
In-Reply-To: <419157@nixpkgs.nixlore.dev>
References: <419157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419157#pullrequestreview-2959396247
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this pull request on NixOS 25.05. Everything seemed to work fine.

## Reviewed points

- `nix-build -A descent3-unwrapped.tests` succeeds.
- I was able to start a single player game on the Pilot Training mission.
- I was able to beat Descent 3: Retribution level 3 in single player.
- I was able to beat Descent 3: Mercenary level 3 in single player.
- I was able to start a single player game on the Dementia (Entropy) mission.
- The `descent3` package works fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 419157`
Commit: `24d85b2503dd431017a83d476c1c112341ec1c60`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- descent3
- descent3-unwrapped

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
