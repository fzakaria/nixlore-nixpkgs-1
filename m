From: "charles37" <charles37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] appium-inspector: init at 2024.3.1
Date: Mon, 11 Mar 2024 21:06:07 +0000
Message-ID: <295120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295120
X-GitHub-Login: charles37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This pull request adds a new package for Appium Inspector, a GUI tool for inspecting and debugging mobile applications using the Appium automation framework.

Appium Inspector is a powerful tool that allows developers and testers to easily inspect the hierarchy of mobile app elements, view and edit app source code, and perform various debugging tasks. It integrates seamlessly with the Appium server and provides a user-friendly interface for interacting with mobile apps.

Homepage: https://github.com/appium/appium-inspector

## Things done

- Built on platform(s)
 - [x] x86_64-linux
 - [ ] aarch64-linux
 - [ ] x86_64-darwin
 - [ ] aarch64-darwin
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
 - [x] NixOS
 - [ ] macOS
 - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295120
base-commit: 48dbdff7aab3fb4a856a9952dde3be3caab1cc68
