From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange: add missing script dependencies
Date: Tue, 10 Dec 2024 15:52:17 +0000
Message-ID: <359602.c2532125352@nixpkgs.nixlore.dev>
In-Reply-To: <359602@nixpkgs.nixlore.dev>
References: <359602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359602#issuecomment-2532125352
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `passthru.tests` for the scripts and I did my best to cover everything, even though some of them are not really that well-documented. As such, the scripts can be tested with:

```
nix-build --attr pkgs.taler-exchange.passthru.tests
```

That said, we should probably merge https://github.com/NixOS/nixpkgs/pull/357535 before this, as it's necessary for the terms generator.
