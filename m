From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdownlint-cli2: 0.9.0 -> 0.13.0
Date: Fri, 07 Jun 2024 09:06:07 +0000
Message-ID: <317966.c2154415519@nixpkgs.nixlore.dev>
In-Reply-To: <317966@nixpkgs.nixlore.dev>
References: <317966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317966#issuecomment-2154415519
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream doesn't want to distribute package-lock.json, can we get the source with `node_modules` from archlinux mirror instead?
If not, this package will remain 0.9.0 forever, or will revert to node-packages/node-packages.nix.

cc @SuperSandro2000 @dotlambda
