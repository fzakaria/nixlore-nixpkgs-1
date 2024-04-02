From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.kmonad: unbreak
Date: Tue, 02 Apr 2024 09:01:31 +0000
Message-ID: <300746.c2031452978@nixpkgs.nixlore.dev>
In-Reply-To: <300746@nixpkgs.nixlore.dev>
References: <300746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300746#issuecomment-2031452978
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's not best practice to upload executables to Hackage

???

> Do you mind elaborating a bit on this?

See `justStaticExecutables` and `enableSeparateBinOutput` [here](https://nixos.org/manual/nixpkgs/unstable/#haskell-packaging-helpers)
