From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross-seed: init at 6.8.4
Date: Fri, 26 Jul 2024 13:21:03 +0000
Message-ID: <329243.r2201722678@nixpkgs.nixlore.dev>
In-Reply-To: <329243@nixpkgs.nixlore.dev>
References: <329243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329243#pullrequestreview-2201722678
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 329243` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cross-seed

Error:
```err
 ./results/cross-seed/bin/cross-seed -h
file:///nix/store/ncqa0hxs5i8hmfnm9izl5y1fa9b803pb-cross-seed-6.0.0-24/lib/node_modules/cross-seed/dist/configuration.js:29
        throw new CrossSeedError(`cross-seed does not have R/W permissions on your config directory.${dockerMessage}`);
              ^

[CrossSeedError: cross-seed does not have R/W permissions on your config directory.]

Node.js v20.14.0
```
