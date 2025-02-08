From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Sat, 08 Feb 2025 03:52:39 +0000
Message-ID: <357744.c2644481473@nixpkgs.nixlore.dev>
In-Reply-To: <357744@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744#issuecomment-2644481473
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This no longer works with 9.10 due to toolchain upgrades, and would need a good deal of backporting on our end to fix. On the plus side, 9.12 now builds to the same level 9.10 did when PR was first opened.
That is, TH doesn't work and executables fail to build, but rest seems fine.

> Consider updating release-cross.nix to build ucrt including haskell stuff!

9.12 only is fine?
