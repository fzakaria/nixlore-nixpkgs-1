From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytorch-pfn-extras: fix build
Date: Thu, 11 Apr 2024 11:34:13 +0000
Message-ID: <303147.c2049494505@nixpkgs.nixlore.dev>
In-Reply-To: <303147@nixpkgs.nixlore.dev>
References: <303147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303147#issuecomment-2049494505
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 303147` at 3853200e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python312Packages.ffcv <https://gist.github.com/natsukium/06062e4bc5f31eebd5f01113d2cb0554>

  3 packages built successfully:

- python311Packages.ffcv
- python311Packages.pytorch-pfn-extras
- python312Packages.pytorch-pfn-extras

It looks like `ffcv` depends on `distutils` and does not support Python 3.12 at all.
