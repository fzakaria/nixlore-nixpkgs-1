From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: _9base (x86_64-darwin)
Date: Sun, 21 Jan 2024 16:44:47 +0000
Message-ID: <282641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282641
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

x86_64-darwin:

1. nix build .#_9base

### Build log

```
error: call to undeclared function 'p9mbtowc'
```
Log: https://hydra.nixos.org/build/246581677/nixlog/1

### Additional context

### Notify maintainers

@jk 

# PR marking broken

* https://github.com/NixOS/nixpkgs/pull/282643

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282641
