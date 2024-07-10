From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] magic-wormhole: make usable with Python 3.12
Date: Wed, 10 Jul 2024 05:25:11 +0000
Message-ID: <325951.c2219589040@nixpkgs.nixlore.dev>
In-Reply-To: <325951@nixpkgs.nixlore.dev>
References: <325951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325951#issuecomment-2219589040
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325951` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python312Packages.magic-wormhole-mailbox-server
- python312Packages.magic-wormhole-mailbox-server.dist
- python312Packages.magic-wormhole-transit-relay
- python312Packages.magic-wormhole-transit-relay.dist

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  4 packages failed to build:

- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info

  10 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-mailbox-server.dist
- python311Packages.magic-wormhole-transit-relay
- python311Packages.magic-wormhole-transit-relay.dist
- python311Packages.magic-wormhole.dist
