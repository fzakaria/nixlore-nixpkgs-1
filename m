From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipeout-rewrite: 0-unstable-2024-11-09 -> 0-unstable-2025-04-17
Date: Fri, 18 Apr 2025 11:40:45 +0000
Message-ID: <399628.r2778384457@nixpkgs.nixlore.dev>
In-Reply-To: <399628@nixpkgs.nixlore.dev>
References: <399628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399628#pullrequestreview-2778384457
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Building & playing normally.

Only concern is getting this at launch: `Failed to load gamecontrollerdb.txt`

I see it is optional [according to the readme](https://github.com/phoboslab/wipeout-rewrite#running), but I think it should probably be included. (All my controllers are working fine, but trying to think of others). https://github.com/NixOS/nixpkgs/pull/348358 would be handy here.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399628`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wipeout-rewrite

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
