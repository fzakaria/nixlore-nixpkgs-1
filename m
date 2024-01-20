From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: hie-bios, implicit-hie
Date: Sat, 20 Jan 2024 23:25:40 +0000
Message-ID: <282423.c1902387712@nixpkgs.nixlore.dev>
In-Reply-To: <282423@nixpkgs.nixlore.dev>
References: <282423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282423#issuecomment-1902387712
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These all succeed
```
nix build .#haskellPackages.hie-bios

nix build .#haskellPackages.ghcide

nix build .#haskellPackages.implicit-hie
```


This is still broken:
```
nix build .#haskellPackages.ghcide-test-utils
```
https://github.com/haskell/haskell-language-server/issues/3994#issuecomment-1902271812
