From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Avoid top-level `with ...;` in `pkgs/development/haskell-modules`
Date: Mon, 01 Apr 2024 15:06:35 +0000
Message-ID: <299015.c2029909340@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015#issuecomment-2029909340
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased on `haskell-updates` a few minutes ago and successfully completed `nixpkgs-review rev HEAD -b haskell-updates`.

I don't believe the ofBorg eval is related:

```
       error: anonymous function at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/development/haskell-modules/hackage-packages.nix:278023:6 called with unexpected argument 'connection'
```
