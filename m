From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: CoinMP (darwin)
Date: Sun, 21 Jan 2024 14:46:28 +0000
Message-ID: <282606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282606
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#CoinMP

(only fails for Darwin)

### Build log

log failures:
aarch64-darwin: https://hydra.nixos.org/build/246540922/nixlog/1
x86_64-darwin: https://hydra.nixos.org/build/246525811/nixlog/1

### Additional context


### Notify maintainers

* No maintainer listed in package.

### Mark package broken

* https://github.com/NixOS/nixpkgs/pull/282609

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282606
