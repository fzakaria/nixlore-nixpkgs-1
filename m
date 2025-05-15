From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] descent3-unwrapped: 1.5.0-beta-unstable-2025-03-25 -> 1.5.0-beta-unstable-2025-05-08
Date: Thu, 15 May 2025 14:56:57 +0000
Message-ID: <406896.r2844063650@nixpkgs.nixlore.dev>
In-Reply-To: <406896@nixpkgs.nixlore.dev>
References: <406896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406896#pullrequestreview-2844063650
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this pull request on NixOS 24.11. Everything seemed to work fine.

## Reviewed points

- At the moment, pull requests that introduce breaking changes are not allowed. (See [the release schedule](https://github.com/NixOS/nixpkgs/issues/390768)). I took a look at Descent 3’s commit log. As far as I can tell, no breaking changes were added to Descent 3.
- `nix-build -A descent3-unwrapped.tests` succeeds.
- I was able to start a single player game on the Pilot Training mission.
- I was able to beat Descent 3: Retribution level 2 in single player.
- I was able to beat Descent 3: Mercenary level 2 in single player.
- I was able to start a single player game on the BlueDevil mission.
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
