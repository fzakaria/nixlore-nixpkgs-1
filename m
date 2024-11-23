From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.5.0 -> 4.5.2
Date: Sat, 23 Nov 2024 12:51:43 +0000
Message-ID: <358332.r2456402748@nixpkgs.nixlore.dev>
In-Reply-To: <358332@nixpkgs.nixlore.dev>
References: <358332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358332#pullrequestreview-2456402748
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 358332` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- tilt
- yarn-berry

All good! Tested with the following commands on `aarch64-darwin`:
```sh
cd /tmp
nix build github:r-ryantm/nixpkgs/70dd9c006f6b83ea50a0e5d72a92955a929b7dba#yarn-berry
mkdir test-package
cd test-package
../result/bin/yarn -v
../result/bin/yarn init
../result/bin/yarn add express
../result/bin/yarn node -p "require('express/package.json').version"
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
