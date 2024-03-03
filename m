From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: Enable tests in some postgres dependent packages
Date: Sun, 03 Mar 2024 12:16:18 +0000
Message-ID: <278926.c1975141240@nixpkgs.nixlore.dev>
In-Reply-To: <278926@nixpkgs.nixlore.dev>
References: <278926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278926#issuecomment-1975141240
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn 

> users-postgresql-simple does not build for ofBorg or for me here. So this is kinda hard to verify.
> 
> The other packages are fine. Maybe we just merge this anyway?

`haskell.packages.ghc948.users-postgresql-simple` builds fine, both before and after the change in this PR.

Seems to be a GHC 9.6 related failure, unrelated to this PR. Should be good to merge.

I also tested building all three packages after rebasing to latest haskell-updates locally. Works.
