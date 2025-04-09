From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.8.0 -> 4.8.1
Date: Wed, 09 Apr 2025 09:26:39 +0000
Message-ID: <397239.c2788985591@nixpkgs.nixlore.dev>
In-Reply-To: <397239@nixpkgs.nixlore.dev>
References: <397239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397239#issuecomment-2788985591
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

All good. Tested with following commands:

```sh
cd /tmp
nix build github:r-ryantm/nixpkgs/240c7ae697c01a2a81f74da9180ebc96b4acf17e#yarn-berry
mkdir test-package
cd test-package
../result/bin/yarn -v
../result/bin/yarn init
../result/bin/yarn add express
../result/bin/yarn node -p "require('express/package.json').version"
```
