From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.energyzero: 0.5.0 -> 1.0.0
Date: Tue, 21 Nov 2023 01:11:06 +0000
Message-ID: <268824.c1820055538@nixpkgs.nixlore.dev>
In-Reply-To: <268824@nixpkgs.nixlore.dev>
References: <268824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268824#issuecomment-1820055538
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure of darwin was caused by sandbox.

Result of `nixpkgs-review pr 268824` at b026c669 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- home-assistant-component-tests.energyzero
- python311Packages.energyzero

--------

Result of `nixpkgs-review pr 268824` at b026c669 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python311Packages.energyzero <https://gist.github.com/natsukium/10a8b7651bbbe085907d89eceecd0677>
