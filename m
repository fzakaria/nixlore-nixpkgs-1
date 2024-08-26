From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.4.0 -> 4.4.1
Date: Mon, 26 Aug 2024 06:00:53 +0000
Message-ID: <337399.r2259815552@nixpkgs.nixlore.dev>
In-Reply-To: <337399@nixpkgs.nixlore.dev>
References: <337399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337399#pullrequestreview-2259815552
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good! Tested with the following commands on `aarch64-darwin`:
```sh
cd /tmp
nix build github:r-ryantm/nixpkgs/f458f520f949ae252ea467295810fa879cf2dd60#yarn-berry
mkdir test-package
cd test-package
../result/bin/yarn -v
../result/bin/yarn init
../result/bin/yarn add express
../result/bin/yarn node -p "require('express/package.json').version"
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
