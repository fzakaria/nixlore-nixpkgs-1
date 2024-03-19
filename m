From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.minio-hs: Use crypton-connection instead of unmaintained connection
Date: Tue, 19 Mar 2024 09:23:54 +0000
Message-ID: <297120.c2006473424@nixpkgs.nixlore.dev>
In-Reply-To: <297120@nixpkgs.nixlore.dev>
References: <297120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297120#issuecomment-2006473424
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, just tried it but got this error:
```
marc@Marcs-M3-Max nixpkgs % ./maintainers/scripts/haskell/regenerate-hackage-packages.sh
Obtaining Hackage data …
Generating compiler configuration …
Running hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix …
hackage2nix: constraint doctest >=0.18 && <0.19 cannot be resolved in Hackage
This could be due the package being missing in the hackage directory
or the file system not being case sensitive.

CallStack (from HasCallStack):
  error, called at hackage2nix/Main.hs:205:34 in main:Main
hackage2nix: thread blocked indefinitely in an MVar operation
```
Have you seen this before?
