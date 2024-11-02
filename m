From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{magic-wormhole-transit-relay: 0.2.1 -> 0.3.1, magic-wormhole: 0.16.0 -> 0.17.0}
Date: Sat, 02 Nov 2024 13:29:27 +0000
Message-ID: <351444.r2411251751@nixpkgs.nixlore.dev>
In-Reply-To: <351444@nixpkgs.nixlore.dev>
References: <351444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351444#pullrequestreview-2411251751
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tahoe-lafs was already broken on master.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 351444`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info

  :white_check_mark: 10 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-transit-relay
- python311Packages.magic-wormhole-transit-relay.dist
- python311Packages.magic-wormhole.dist
- python312Packages.magic-wormhole-transit-relay
- python312Packages.magic-wormhole-transit-relay.dist

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
