From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Wed, 12 Jun 2024 21:15:43 +0000
Message-ID: <318837.c2163915414@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2163915414
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I struggle with is that sometimes Cabal doesn’t notice changes to the package db surface. E.g. No build plan because of a missing dependency -> I update the Nix shell -> cabal doesn’t pick up the now available package -> cabal clean -> now it works

yeah this is what I was talking about
