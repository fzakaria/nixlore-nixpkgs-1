From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.4.1 -> 4.5.0
Date: Thu, 19 Sep 2024 18:31:18 +0000
Message-ID: <342992.r2316423616@nixpkgs.nixlore.dev>
In-Reply-To: <342992@nixpkgs.nixlore.dev>
References: <342992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342992#pullrequestreview-2316423616
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 342992` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- tilt
- yarn-berry

All good! Tested with the following commands on `aarch64-darwin`:
```sh
cd /tmp
nix build github:r-ryantm/nixpkgs/9023fea2d7da84f4964cf3fd5b209589da90a6f6#yarn-berry
mkdir test-package
cd test-package
../result/bin/yarn -v
../result/bin/yarn init
../result/bin/yarn add express
../result/bin/yarn node -p "require('express/package.json').version"
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
