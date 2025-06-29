From: "x71c9" <x71c9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] atar: init at 0.1.25
Date: Sun, 29 Jun 2025 10:32:17 +0000
Message-ID: <420955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955
X-GitHub-Login: x71c9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ephemeral Terraform runner that applies a configuration on start, displays output variables, and automatically destroys all resources on exit or failure.

Homepage: [https://github.com/x71c9/atar](https://github.com/x71c9/atar)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [x] Basic functionality (manual run tested on both Linux and macOS)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] (Package updates) Added a release notes entry if the change is major or breaking
- [x] (Module updates) Added a release notes entry if the change is significant
- [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/420955
base-commit: e3f7c9d5dca47aefece730ff20e2ad1a05ec93e3
