From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.3.1 -> 4.4.0
Date: Sat, 17 Aug 2024 16:58:50 +0000
Message-ID: <332104.c2294913008@nixpkgs.nixlore.dev>
In-Reply-To: <332104@nixpkgs.nixlore.dev>
References: <332104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332104#issuecomment-2294913008
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All good! Tested with the following commands on `aarch64-darwin`:

```sh
cd /tmp
nix build github:r-ryantm/nixpkgs/05ad3979d3a621a9cdff168dff8f1397909b04fc#yarn-berry
mkdir test-package
cd test-package
../result/bin/yarn -v
../result/bin/yarn init
../result/bin/yarn add express
../result/bin/yarn node -p "require('express/package.json').version"
```
