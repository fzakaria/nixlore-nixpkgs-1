From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.1.0 -> 4.1.1
Date: Thu, 07 Mar 2024 06:47:19 +0000
Message-ID: <293968.r1921567365@nixpkgs.nixlore.dev>
In-Reply-To: <293968@nixpkgs.nixlore.dev>
References: <293968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293968#pullrequestreview-1921567365
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good! Tested with the following commands on `aarch64-darwin`:

```sh
nix-build -A yarn-berry https://github.com/r-ryantm/nixpkgs/archive/7e77010b6c9fa2210ce9c0b63665c4b52490148d.tar.gz
cd /tmp
mkdir test-package
cd test-package
/nix/store/9c7ff1pixs3xbzhaiy75skxx9hqgb9rq-yarn-berry/bin/yarn -v
/nix/store/9c7ff1pixs3xbzhaiy75skxx9hqgb9rq-yarn-berry/bin/yarn init
/nix/store/9c7ff1pixs3xbzhaiy75skxx9hqgb9rq-yarn-berry/bin/yarn add express
/nix/store/9c7ff1pixs3xbzhaiy75skxx9hqgb9rq-yarn-berry/bin/yarn node -p "require('express/package.json').version"
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
