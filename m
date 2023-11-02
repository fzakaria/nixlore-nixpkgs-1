From: "voidus" <voidus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.daemons: Only mark broken on ghc < 9.6
Date: Thu, 02 Nov 2023 04:13:40 +0000
Message-ID: <264934.c1790036598@nixpkgs.nixlore.dev>
In-Reply-To: <264934@nixpkgs.nixlore.dev>
References: <264934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264934#issuecomment-1790036598
X-GitHub-Login: voidus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build haskell.packages.ghc865Binary.daemons
@ofborg build haskell.packages.ghc88.daemons
@ofborg build haskell.packages.ghc810.daemons
@ofborg build haskell.packages.ghc90.daemons
@ofborg build haskell.packages.ghc92.daemons
@ofborg build haskell.packages.ghc94.daemons
@ofborg build haskell.packages.ghc96.daemons
