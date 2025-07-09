From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Wed, 09 Jul 2025 02:36:09 +0000
Message-ID: <423686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`?
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [ ] NixOS test(s)
  - [x] package tests
  - [ ] lib/tests or pkgs/test
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (e.g. `./result/bin/turborepo-remote-cache --help` and a basic cache round-trip)
- [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [ ] (Module updates) Added a release notes entry if significant
- [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423686
base-commit: c4ac82ba328b0b570c6a8e4725af89655f91517a
