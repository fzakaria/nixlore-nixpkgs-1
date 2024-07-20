From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix `regenerate-hackage-packages.sh`, and `Cabal_3_12_1_0`
Date: Sat, 20 Jul 2024 06:11:30 +0000
Message-ID: <327556.c2240945774@nixpkgs.nixlore.dev>
In-Reply-To: <327556@nixpkgs.nixlore.dev>
References: <327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327556#issuecomment-2240945774
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn can we add a CI job that checks 
```
./maintainers/scripts/haskell/regenerate-hackage-packages.sh
```
exits successfully with 0 status?
