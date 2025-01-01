From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.5.3 -> 4.6.0
Date: Wed, 01 Jan 2025 11:03:24 +0000
Message-ID: <369908.r2526832772@nixpkgs.nixlore.dev>
In-Reply-To: <369908@nixpkgs.nixlore.dev>
References: <369908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369908#pullrequestreview-2526832772
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@NixOS/nixpkgs-merge-bot merge

Result of `nixpkgs-review pr 369908` run on aarch64-darwin

  :white_check_mark: 3 packages built:

- affine
- tilt
- yarn-berry

All good! Tested with the following commands on `aarch64-darwin`:
```sh
cd /tmp
nix build github:r-ryantm/nixpkgs/7e5f439281110fdb6f68c45a773bb2c7ba20372f#yarn-berry
mkdir test-package
cd test-package
../result/bin/yarn -v
../result/bin/yarn init
../result/bin/yarn add express
../result/bin/yarn node -p "require('express/package.json').version"
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
