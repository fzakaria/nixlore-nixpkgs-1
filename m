From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deadd-notification-center
Date: Thu, 12 Jun 2025 23:02:56 +0000
Message-ID: <407249.c2968389563@nixpkgs.nixlore.dev>
In-Reply-To: <407249@nixpkgs.nixlore.dev>
References: <407249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407249#issuecomment-2968389563
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I'm not sure if this is really a good solution, there is already ghc 9.{8,9,10,11,12,13,14} now, adding this to everyone sounds like not a good solution.

Does the patch to `configfile` break building with older `mtl` versions? I did not see any restriction in the patch updated cabal file. I was under the impression if we patch `configfile` in `pkgs/development/haskell-modules/configuration-common.nix` instead of each specific GHC expression, it should work for all versions, right?
