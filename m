From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellUpdates `Cabal_3_12_0_0`
Date: Wed, 03 Jul 2024 22:06:00 +0000
Message-ID: <324425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324425
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
nix build nixpkgs/haskell-updates#haskellPackages.Cabal_3_12_0_0
```
currently fails

It requires `Cabal-syntax` 3.12. I believe this in pinned to 3.10 somewhere in NixPkgs, but do not know where.
https://hackage.haskell.org/package/Cabal-3.12.0.0

### Build log

### Additional context

Add any other context about the problem here.

### Notify maintainers

No maintainers
https://search.nixos.org/packages?channel=unstable&show=haskellPackages.Cabal_3_12_0_0&from=0&size=50&sort=relevance&type=packages&query=cabal

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324425
