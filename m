From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.llvm-tf
Date: Fri, 12 Jul 2024 21:19:56 +0000
Message-ID: <326648.c2226368628@nixpkgs.nixlore.dev>
In-Reply-To: <326648@nixpkgs.nixlore.dev>
References: <326648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326648#issuecomment-2226368628
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file is not automatically generated. Lines just get automatically added sometimes. We can just remove the line and run `maintainers/scripts/haskell/regenerate-hackage-packages.sh`
