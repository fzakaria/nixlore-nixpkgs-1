From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.5.2 -> 4.5.3
Date: Thu, 12 Dec 2024 04:46:57 +0000
Message-ID: <364183.r2497597654@nixpkgs.nixlore.dev>
In-Reply-To: <364183@nixpkgs.nixlore.dev>
References: <364183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364183#pullrequestreview-2497597654
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 364183` run on aarch64-darwin

  2 packages built:

- tilt
- yarn-berry

All good! Tested with the following commands on `aarch64-darwin`:
```sh
cd /tmp
nix build github:r-ryantm/nixpkgs/4e2915239b74735710918ce3ea341775c3972960#yarn-berry
mkdir test-package
cd test-package
../result/bin/yarn -v
../result/bin/yarn init
../result/bin/yarn add express
../result/bin/yarn node -p "require('express/package.json').version"
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
