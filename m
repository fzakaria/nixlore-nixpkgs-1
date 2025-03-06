From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.6.0 -> 4.7.0
Date: Thu, 06 Mar 2025 12:56:01 +0000
Message-ID: <387414.c2703775761@nixpkgs.nixlore.dev>
In-Reply-To: <387414@nixpkgs.nixlore.dev>
References: <387414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387414#issuecomment-2703775761
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

All good. Tested with following commands:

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
