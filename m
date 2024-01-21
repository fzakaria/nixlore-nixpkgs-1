From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: StormLib (darwin)
Date: Sun, 21 Jan 2024 16:33:11 +0000
Message-ID: <282634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282634
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

At Darwin:
1. nix build .#StormLib

### Build log

```
error: call to undeclared function 'LibTomMalloc'
```
Log files:
- aarch64-darwin: https://hydra.nixos.org/build/246503818/nixlog/1
- x86_64-darwin: https://hydra.nixos.org/build/246485173/nixlog/1

### Additional context

### Notify maintainers

@aanderse @karolchmist

# PR marking broken

* https://github.com/NixOS/nixpkgs/pull/282636

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282634
