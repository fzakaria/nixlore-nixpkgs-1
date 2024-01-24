From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.17.1 -> 1.17.2
Date: Wed, 24 Jan 2024 12:45:23 +0000
Message-ID: <283446.c1908054928@nixpkgs.nixlore.dev>
In-Reply-To: <283446@nixpkgs.nixlore.dev>
References: <283446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283446#issuecomment-1908054928
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog looks good.

Because of the now unfree license, I tested with

```sh
NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A consul.tests https://github.com/r-ryantm/nixpkgs/archive/1be590829b685f2fd54a7e1ab8f3263591f1ae4c.tar.gz
```

and tests pass.

Merging.
