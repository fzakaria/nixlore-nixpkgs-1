From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Wed, 12 Jun 2024 16:34:26 +0000
Message-ID: <318837.c2163470249@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2163470249
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What kind of changes do you do where recompilation is needed and the package db surface does not change. It sounds kinda rare to me. e.g. how does a revision matter to a downstream package?

What I struggle with is that sometimes Cabal doesn’t notice changes to the package db surface. E.g. No build plan because of a missing dependency -> I update the Nix shell -> cabal doesn’t pick up the now available package -> cabal clean -> now it works
