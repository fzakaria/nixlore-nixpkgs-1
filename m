From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: EBTKS (darwin)
Date: Sun, 21 Jan 2024 15:48:56 +0000
Message-ID: <282626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282626
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

For x86_64-darwin, aarch64-darwin:

1. nix build .#EBTKS

### Build log

> error: ISO C++17 does not allow 'register' storage class specifier

* x86_64-darwin: https://hydra.nixos.org/build/246435118/nixlog/1
* aarch64-darwin: https://hydra.nixos.org/build/246550775/nixlog/1

### Additional context


### Notify maintainers

@bcdarwin

### PR marking broken

* https://github.com/NixOS/nixpkgs/pull/282627

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282626
