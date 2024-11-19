From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.readchar: 4.2.0 -> 4.2.1
Date: Tue, 19 Nov 2024 15:37:46 +0000
Message-ID: <356823.c2486057265@nixpkgs.nixlore.dev>
In-Reply-To: <356823@nixpkgs.nixlore.dev>
References: <356823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356823#issuecomment-2486057265
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 356823`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_0

  :white_check_mark: 34 packages built:

- conkeyscan
- instawow
- moodle-dl
- mov-cli
- netbox (netbox_4_1)
- open-interpreter (python312Packages.open-interpreter)
- pacu
- python311Packages.aioboto3
- python311Packages.aiohttp-client-cache
- python311Packages.chalice
- python311Packages.inquirer
- python311Packages.netbox-bgp
- python311Packages.netbox-documents
- python311Packages.netbox-reorder-rack
- python311Packages.open-interpreter
- python311Packages.readchar
- python311Packages.slack-bolt
- python311Packages.strawberry-django
- python311Packages.strawberry-graphql
- python311Packages.toggl-cli
- python311Packages.translatepy
- python312Packages.aioboto3
- python312Packages.aiohttp-client-cache
- python312Packages.chalice
- python312Packages.inquirer
- python312Packages.netbox-bgp
- python312Packages.netbox-documents
- python312Packages.netbox-reorder-rack
- python312Packages.readchar
- python312Packages.slack-bolt
- python312Packages.strawberry-django
- python312Packages.strawberry-graphql
- python312Packages.toggl-cli
- translatepy (python312Packages.translatepy)

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_0

  :white_check_mark: 34 packages built:

- conkeyscan
- instawow
- moodle-dl
- mov-cli
- netbox (netbox_4_1)
- open-interpreter (python312Packages.open-interpreter)
- pacu
- python311Packages.aioboto3
- python311Packages.aiohttp-client-cache
- python311Packages.chalice
- python311Packages.inquirer
- python311Packages.netbox-bgp
- python311Packages.netbox-documents
- python311Packages.netbox-reorder-rack
- python311Packages.open-interpreter
- python311Packages.readchar
- python311Packages.slack-bolt
- python311Packages.strawberry-django
- python311Packages.strawberry-graphql
- python311Packages.toggl-cli
- python311Packages.translatepy
- python312Packages.aioboto3
- python312Packages.aiohttp-client-cache
- python312Packages.chalice
- python312Packages.inquirer
- python312Packages.netbox-bgp
- python312Packages.netbox-documents
- python312Packages.netbox-reorder-rack
- python312Packages.readchar
- python312Packages.slack-bolt
- python312Packages.strawberry-django
- python312Packages.strawberry-graphql
- python312Packages.toggl-cli
- translatepy (python312Packages.translatepy)

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- netbox_4_0
- open-interpreter
- python311Packages.open-interpreter
- python312Packages.open-interpreter

  :x: 23 packages failed to build:

- instawow
- netbox (netbox_4_1)
- pacu
- python311Packages.aioboto3
- python311Packages.aiohttp-client-cache
- python311Packages.chalice <https://gist.github.com/natsukium/f7f6256f70bf0117717234eed7f8f12f>
- python311Packages.netbox-bgp
- python311Packages.netbox-documents
- python311Packages.netbox-reorder-rack
- python311Packages.slack-bolt
- python311Packages.strawberry-django
- python311Packages.strawberry-graphql
- python311Packages.toggl-cli <https://gist.github.com/natsukium/e0047fa365fd11d0cd48e1267fcc4fe3>
- python312Packages.aioboto3
- python312Packages.aiohttp-client-cache
- python312Packages.chalice <https://gist.github.com/natsukium/9a95acab1f3fc5b36e3ca7fb97832794>
- python312Packages.netbox-bgp
- python312Packages.netbox-documents
- python312Packages.netbox-reorder-rack
- python312Packages.slack-bolt
- python312Packages.strawberry-django
- python312Packages.strawberry-graphql
- python312Packages.toggl-cli <https://gist.github.com/natsukium/26406c5f08e19bc15247f62954ae42a7>

  :white_check_mark: 9 packages built:

- conkeyscan
- moodle-dl
- mov-cli
- python311Packages.inquirer
- python311Packages.readchar
- python311Packages.translatepy
- python312Packages.inquirer
- python312Packages.readchar
- translatepy (python312Packages.translatepy)

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- netbox_4_0
- open-interpreter
- python311Packages.open-interpreter
- python312Packages.open-interpreter

  :x: 23 packages failed to build:

- instawow
- netbox (netbox_4_1)
- pacu
- python311Packages.aioboto3
- python311Packages.aiohttp-client-cache
- python311Packages.chalice <https://gist.github.com/natsukium/cde043d6cc2d161551547ac09b33e4b3>
- python311Packages.netbox-bgp
- python311Packages.netbox-documents
- python311Packages.netbox-reorder-rack
- python311Packages.slack-bolt
- python311Packages.strawberry-django
- python311Packages.strawberry-graphql
- python311Packages.toggl-cli <https://gist.github.com/natsukium/d2fec2f1b05c0b8881e0584631402ceb>
- python312Packages.aioboto3
- python312Packages.aiohttp-client-cache
- python312Packages.chalice <https://gist.github.com/natsukium/71a3306b091abda6d65a2f5bf9b65944>
- python312Packages.netbox-bgp
- python312Packages.netbox-documents
- python312Packages.netbox-reorder-rack
- python312Packages.slack-bolt
- python312Packages.strawberry-django
- python312Packages.strawberry-graphql
- python312Packages.toggl-cli <https://gist.github.com/natsukium/57f6ee6de83f3f937c9ea7ce59c1f0f9>

  :white_check_mark: 9 packages built:

- conkeyscan
- moodle-dl
- mov-cli
- python311Packages.inquirer
- python311Packages.readchar
- python311Packages.translatepy
- python312Packages.inquirer
- python312Packages.readchar
- translatepy (python312Packages.translatepy)
