From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch udev rules typo to enable Joycons
Date: Sun, 26 Jan 2025 14:17:04 +0000
Message-ID: <376922.r2574295215@nixpkgs.nixlore.dev>
In-Reply-To: <376922@nixpkgs.nixlore.dev>
References: <376922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376922#pullrequestreview-2574295215
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Minor nitpick: you might want to use `substituteInPlace` rather than `sed`. Honestly don't know the particular benefits, but it's probably better to use nix specific functions. [Here's an example](https://github.com/NixOS/nixpkgs/blob/825479c345a7f806485b7f00dbe3abb50641b083/pkgs/by-name/ga/game-devices-udev-rules/package.nix#L22) from my `game-devices-udev-rules` package.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376922`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- torzu

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
