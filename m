From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-graphene: fix dependency on graphene
Date: Sat, 21 Oct 2023 10:08:10 +0000
Message-ID: <262103.c1773741556@nixpkgs.nixlore.dev>
In-Reply-To: <262103@nixpkgs.nixlore.dev>
References: <262103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262103#issuecomment-1773741556
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot figure out for the life of me how to test this. Specifically, it's quite unclear how to regenerate `pkgs/development/haskell-modules/hackage-packages.nix` without updating the entire Hackage snapshot

Drop the all-cabal-hashes commit and run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`.
