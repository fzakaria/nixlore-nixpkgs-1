From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] criticality-score: migrate from python3Packages; 1.0.8 -> 2.0.4
Date: Tue, 31 Dec 2024 17:34:18 +0000
Message-ID: <369711.c2566616109@nixpkgs.nixlore.dev>
In-Reply-To: <369711@nixpkgs.nixlore.dev>
References: <369711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369711#issuecomment-2566616109
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369711`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- gnomeExtensions.pano
- gtkd
- libgda <https://gist.github.com/natsukium/b8e9c08aab84ba705e6232f8ae905511>
- libgdamm
- libgdamm.dev
- planner
- sequeler
- tilix

  :white_check_mark: 3 packages built:

- criticality-score
- mud
- svdtools

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- gnomeExtensions.pano
- gtkd
- libgda <https://gist.github.com/natsukium/a909f5388943c6bd2a274490e332cd2d>
- libgdamm
- libgdamm.dev
- planner
- sequeler
- tilix

  :white_check_mark: 3 packages built:

- criticality-score
- mud
- svdtools

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- criticality-score
- gtkd
- libgda
- mud
- planner
- svdtools

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- criticality-score
- gtkd
- libgda
- mud
- planner
- svdtools
