From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix slither-analyzer by upgrading its python dependencies | slither-analyzer: 0.10.1 -> 0.10.2
Date: Sun, 24 Mar 2024 17:10:51 +0000
Message-ID: <298687.c2016874790@nixpkgs.nixlore.dev>
In-Reply-To: <298687@nixpkgs.nixlore.dev>
References: <298687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298687#issuecomment-2016874790
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of now:

Result of `nixpkgs-review pr 298687` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- echidna
- python311Packages.py-eth-sig-utils
- python311Packages.py-eth-sig-utils.dist
- python312Packages.py-eth-sig-utils
- python312Packages.py-eth-sig-utils.dist

  14 packages failed to build:

- python311Packages.labgrid
- python311Packages.labgrid.dist
- python311Packages.strawberry-graphql
- python311Packages.strawberry-graphql.dist
- python312Packages.labgrid
- python312Packages.labgrid.dist
- python312Packages.magic-wormhole
- python312Packages.magic-wormhole-mailbox-server
- python312Packages.magic-wormhole-mailbox-server.dist
- python312Packages.magic-wormhole-transit-relay
- python312Packages.magic-wormhole-transit-relay.dist
- python312Packages.magic-wormhole.dist
- python312Packages.strawberry-graphql
- python312Packages.strawberry-graphql.dist

  70 packages built:

- authentik
- baserow
- baserow.dist
- buildbot
- buildbot-full
- buildbot-ui
- buildbot-worker
- buildbot-worker.dist
- buildbot.dist
- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python311Packages.magic-wormhole)
- magic-wormhole.dist (python311Packages.magic-wormhole.dist)
- paperless-ngx
- python311Packages.autobahn
- python311Packages.autobahn.dist
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.channels-redis.dist
- python311Packages.channels.dist
- python311Packages.daphne
- python311Packages.daphne.dist
- python311Packages.eth-account
- python311Packages.eth-account.dist
- python311Packages.eth-keyfile
- python311Packages.eth-keyfile.dist
- python311Packages.eth-keys
- python311Packages.eth-keys.dist
- python311Packages.eth-rlp
- python311Packages.eth-rlp.dist
- python311Packages.hexbytes
- python311Packages.hexbytes.dist
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-mailbox-server.dist
- python311Packages.magic-wormhole-transit-relay
- python311Packages.magic-wormhole-transit-relay.dist
- python311Packages.rlp
- python311Packages.rlp.dist
- slither-analyzer (python311Packages.slither-analyzer)
- slither-analyzer.dist (python311Packages.slither-analyzer.dist)
- python311Packages.web3
- python311Packages.web3.dist
- python312Packages.autobahn
- python312Packages.autobahn.dist
- python312Packages.channels
- python312Packages.channels-redis
- python312Packages.channels-redis.dist
- python312Packages.channels.dist
- python312Packages.daphne
- python312Packages.daphne.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-rlp
- python312Packages.eth-rlp.dist
- python312Packages.hexbytes
- python312Packages.hexbytes.dist
- python312Packages.rlp
- python312Packages.rlp.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.web3
- python312Packages.web3.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info

Checking if there were any regressions...
