From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.haskellPackages; changing a packages revision doens't update its pkg-db id
Date: Tue, 11 Jun 2024 17:26:31 +0000
Message-ID: <318837.c2161271879@nixpkgs.nixlore.dev>
In-Reply-To: <318837@nixpkgs.nixlore.dev>
References: <318837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318837#issuecomment-2161271879
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cabal creates the so called “installed package ID”, as you can see Cabal considers the source as uniquely identified as name plus version: <https://cabal.readthedocs.io/en/stable/package-concepts.html#package-names-and-versions>. Name without anything is only the case if the package db entry stems from GHC's core package db.
