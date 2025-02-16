From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rubicon-objc: fix build
Date: Sun, 16 Feb 2025 01:56:25 +0000
Message-ID: <382465.c2661187408@nixpkgs.nixlore.dev>
In-Reply-To: <382465@nixpkgs.nixlore.dev>
References: <382465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382465#issuecomment-2661187408
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382465`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- aw-notify <https://gist.github.com/natsukium/af6ec47ca29dbf66a80dd13690d847a7>
- python313Packages.desktop-notifier
- python313Packages.maestral
- python313Packages.rubicon-objc <https://gist.github.com/natsukium/b486d64d23f2ea6abeeb34035f849065>

  :white_check_mark: 3 packages built:

- maestral (python312Packages.maestral)
- python312Packages.desktop-notifier
- python312Packages.rubicon-objc

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- aw-notify <https://gist.github.com/natsukium/f36fec533b253374bc24091e95812740>

  :white_check_mark: 6 packages built:

- maestral (python312Packages.maestral)
- python312Packages.desktop-notifier
- python312Packages.rubicon-objc
- python313Packages.desktop-notifier
- python313Packages.maestral
- python313Packages.rubicon-objc
