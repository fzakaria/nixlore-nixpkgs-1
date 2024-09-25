From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.autobahn: 23.6.2 -> 24.4.2
Date: Wed, 25 Sep 2024 14:23:47 +0000
Message-ID: <344348.r2328437399@nixpkgs.nixlore.dev>
In-Reply-To: <344348@nixpkgs.nixlore.dev>
References: <344348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344348#pullrequestreview-2328437399
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 344348` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- baserow
- baserow.dist
- python312Packages.magic-wormhole-mailbox-server
- python312Packages.magic-wormhole-mailbox-server.dist
- python312Packages.magic-wormhole-transit-relay
- python312Packages.magic-wormhole-transit-relay.dist

  4 packages failed to build:

- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info

  46 packages built:

- authentik
- buildbot (buildbotPackages.buildbot)
- buildbot-full (buildbotPackages.buildbot-full)
- buildbot-ui (buildbotPackages.buildbot-ui)
- buildbot-worker (buildbotPackages.buildbot-worker)
- buildbot-worker.dist (buildbotPackages.buildbot-worker.dist)
- buildbot.dist (buildbotPackages.buildbot.dist)
- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python312Packages.magic-wormhole)
- magic-wormhole.dist (python312Packages.magic-wormhole.dist)
- paperless-ngx
- python311Packages.autobahn
- python311Packages.autobahn.dist
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.channels-redis.dist
- python311Packages.channels.dist
- python311Packages.daphne
- python311Packages.daphne.dist
- python311Packages.labgrid
- python311Packages.labgrid.dist
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-mailbox-server.dist
- python311Packages.magic-wormhole-transit-relay
- python311Packages.magic-wormhole-transit-relay.dist
- python311Packages.magic-wormhole.dist
- python311Packages.spake2
- python311Packages.spake2.dist
- python311Packages.strawberry-graphql
- python311Packages.strawberry-graphql.dist
- python312Packages.autobahn
- python312Packages.autobahn.dist
- python312Packages.channels
- python312Packages.channels-redis
- python312Packages.channels-redis.dist
- python312Packages.channels.dist
- python312Packages.daphne
- python312Packages.daphne.dist
- python312Packages.labgrid
- python312Packages.labgrid.dist
- python312Packages.spake2
- python312Packages.spake2.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist

`tahoe-lafs` is already broken on master

Reviewed-by: mjoerg <mjoerg@users.noreply.github.com>
