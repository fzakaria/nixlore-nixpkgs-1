From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC >= 9.6 TemplateHaskell doesn't work in pkgsStatic
Date: Thu, 31 Oct 2024 03:13:49 +0000
Message-ID: <275304.c2448933670@nixpkgs.nixlore.dev>
In-Reply-To: <275304@nixpkgs.nixlore.dev>
References: <275304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275304#issuecomment-2448933670
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original case in this issue https://github.com/NixOS/nixpkgs/issues/275304#issue-2047720447
```
nix build nixpkgs#legacyPackages.x86_64-linux.pkgsStatic.haskell.packages.ghc98.Diff
```
succeeds for me, now.
