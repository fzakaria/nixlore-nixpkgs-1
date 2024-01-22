From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.safe-pysha3: fix build
Date: Mon, 22 Jan 2024 19:37:23 +0000
Message-ID: <282737.c1904678462@nixpkgs.nixlore.dev>
In-Reply-To: <282737@nixpkgs.nixlore.dev>
References: <282737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282737#issuecomment-1904678462
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282737` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python311Packages.py-eth-sig-utils
- python311Packages.py-eth-sig-utils.dist
- python312Packages.autobahn
- python312Packages.autobahn.dist
- python312Packages.labgrid
- python312Packages.labgrid.dist
- python312Packages.magic-wormhole-mailbox-server
- python312Packages.magic-wormhole-mailbox-server.dist
- python312Packages.magic-wormhole-transit-relay
- python312Packages.magic-wormhole-transit-relay.dist
- python312Packages.py-eth-sig-utils
- python312Packages.py-eth-sig-utils.dist

  4 packages failed to build:

- python311Packages.labgrid
- python311Packages.labgrid.dist
- python312Packages.py-ecc
- python312Packages.py-ecc.dist

  72 packages built:

- baserow
- baserow.dist
- buildbot
- buildbot-full
- buildbot-ui
- buildbot-worker
- buildbot-worker.dist
- buildbot.dist
- echidna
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
- python311Packages.eth-abi
- python311Packages.eth-abi.dist
- python311Packages.eth-account
- python311Packages.eth-account.dist
- python311Packages.eth-hash
- python311Packages.eth-hash.dist
- python311Packages.eth-keyfile
- python311Packages.eth-keyfile.dist
- python311Packages.eth-keys
- python311Packages.eth-keys.dist
- python311Packages.eth-rlp
- python311Packages.eth-rlp.dist
- python311Packages.eth-utils
- python311Packages.eth-utils.dist
- python311Packages.hexbytes
- python311Packages.hexbytes.dist
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-mailbox-server.dist
- python311Packages.magic-wormhole-transit-relay
- python311Packages.magic-wormhole-transit-relay.dist
- python311Packages.py-ecc
- python311Packages.py-ecc.dist
- python311Packages.rlp
- python311Packages.rlp.dist
- python311Packages.safe-pysha3
- python311Packages.safe-pysha3.dist
- slither-analyzer (python311Packages.slither-analyzer)
- slither-analyzer.dist (python311Packages.slither-analyzer.dist)
- python311Packages.strawberry-graphql
- python311Packages.strawberry-graphql.dist
- python311Packages.web3
- python311Packages.web3.dist
- python312Packages.eth-abi
- python312Packages.eth-abi.dist
- python312Packages.eth-hash
- python312Packages.eth-hash.dist
- python312Packages.eth-rlp
- python312Packages.eth-rlp.dist
- python312Packages.eth-utils
- python312Packages.eth-utils.dist
- python312Packages.hexbytes
- python312Packages.hexbytes.dist
- python312Packages.rlp
- python312Packages.rlp.dist
- python312Packages.safe-pysha3
- python312Packages.safe-pysha3.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
