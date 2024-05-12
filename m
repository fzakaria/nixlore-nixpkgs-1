From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.2.1 -> 4.2.2
Date: Sun, 12 May 2024 13:04:26 +0000
Message-ID: <311057.r2051374778@nixpkgs.nixlore.dev>
In-Reply-To: <311057@nixpkgs.nixlore.dev>
References: <311057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311057#pullrequestreview-2051374778
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good! Tested with the following commands on aarch64-darwin:

```sh
nix build github:r-ryantm/nixpkgs/ad4b815f320852c94c6335a71cec3e30eb2e2abd#yarn-berry
cd /tmp
mkdir test-package
cd test-package
/nix/store/x0l5dh640yl11mwqz5h4hvayid86vlvj-yarn-berry-4.2.2/bin/yarn -v
/nix/store/x0l5dh640yl11mwqz5h4hvayid86vlvj-yarn-berry-4.2.2/bin/yarn init
/nix/store/x0l5dh640yl11mwqz5h4hvayid86vlvj-yarn-berry-4.2.2/bin/yarn add express
/nix/store/x0l5dh640yl11mwqz5h4hvayid86vlvj-yarn-berry-4.2.2/bin/yarn node -p "require('express/package.json').version"
```

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
