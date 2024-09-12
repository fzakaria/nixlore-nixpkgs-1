From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Thu, 12 Sep 2024 20:31:55 +0000
Message-ID: <341279.r2301360438@nixpkgs.nixlore.dev>
In-Reply-To: <341279@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#pullrequestreview-2301360438
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

just kidding:

Result of `nixpkgs-review pr 341279` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- klong

Looks like the hash is wrong
```
error: hash mismatch in fixed-output derivation '/nix/store/ck3gc6s14zq8p9cmpwvvbdk8jvcmyhl8-klong20221212.tgz.drv':
         specified: sha256-2IuD3sanS4Rmq0CnBqWTJWx7SJdz2EMdn+8uKhBAC7c=
            got:    sha256-XhpIdyKKPGQ6mdv9LXPmC8P6hW4mFawv54yANw5/lrQ=
```
