From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: marked broken, `semaphore-compat` on both `master` and `haskell-updates`
Date: Sun, 03 Mar 2024 07:10:27 +0000
Message-ID: <292962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292962
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```
nix build nixpkgs#haskellPackages.semaphore-compat
```
or
```
nix build nixpkgs/haskell-updates#haskellPackages.semaphore-compat
```

### Build log

Package is marked broken, there is no build error.

### Notify maintainers
no maintainer

package https://hackage.haskell.org/package/semaphore-compat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292962
