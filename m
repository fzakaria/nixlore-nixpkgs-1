From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.splitmix: fix build on js backend
Date: Sun, 30 Mar 2025 21:40:11 +0000
Message-ID: <393855.c2764757857@nixpkgs.nixlore.dev>
In-Reply-To: <393855@nixpkgs.nixlore.dev>
References: <393855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393855#issuecomment-2764757857
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.ghcjs.haskell.packages.ghc912.splitmix` or so.
That said, this fixes a runtime issue, so I don't know how to test entirely within nixpkgs.

It was tested in [miso](https://github.com/dmjio/miso/pull/823/files#diff-b8ed06757045fac949c89f2139a862498ad2b6d1f82c61a31e7c91d6cf0eaa70R14) and [obelisk](https://github.com/obsidiansystems/obelisk/pull/1093/files#diff-7ca93ae5dd23f53321be28f71ce7be8d28bb64bba477ad272b03040190467743R8-R12)
