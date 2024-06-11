From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Tue, 11 Jun 2024 17:30:49 +0000
Message-ID: <318837.c2161279339@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2161279339
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For us the package db is always installed with ghc, no? + it’s not always just name + version, look at ghc-pkg describe <somepackage> when in a devShell
