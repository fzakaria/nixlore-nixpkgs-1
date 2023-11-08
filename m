From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wagtail: 5.1.1 -> 5.1.3
Date: Wed, 08 Nov 2023 14:51:48 +0000
Message-ID: <266275.c1802044494@nixpkgs.nixlore.dev>
In-Reply-To: <266275@nixpkgs.nixlore.dev>
References: <266275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266275#issuecomment-1802044494
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266275` at b5b93529 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python310Packages.wagtail
- python310Packages.wagtail-factories
- python310Packages.wagtail-localize
- python311Packages.wagtail
- python311Packages.wagtail-factories
- python311Packages.wagtail-localize

--------

Result of `nixpkgs-review pr 266275` at b5b93529 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python310Packages.wagtail
- python310Packages.wagtail-factories
- python310Packages.wagtail-localize
- python311Packages.wagtail
- python311Packages.wagtail-factories
- python311Packages.wagtail-localize

It looks like the pillow-heif which is a dependency cannot be built.
