From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.easyenergy: 0.3.1 -> 1.0.0
Date: Tue, 21 Nov 2023 01:09:43 +0000
Message-ID: <268825.c1820054472@nixpkgs.nixlore.dev>
In-Reply-To: <268825@nixpkgs.nixlore.dev>
References: <268825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268825#issuecomment-1820054472
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure of darwin was caused by the sandbox.

Result of `nixpkgs-review pr 268825` at a2d9f04b run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python311Packages.easyenergy <https://gist.github.com/natsukium/a2161f3a01f39895aedf10f55acf8596>

--------

Result of `nixpkgs-review pr 268825` at a2d9f04b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- home-assistant-component-tests.easyenergy
- python311Packages.easyenergy
