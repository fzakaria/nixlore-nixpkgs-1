From: "perhurt" <perhurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tdf: 0.2.0 -> 0.3.0
Date: Tue, 03 Jun 2025 08:49:01 +0000
Message-ID: <413528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413528
X-GitHub-Login: perhurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated tdf to newest release version (0.3.0).

Changelog: https://github.com/itsjunetime/tdf/blob/main/CHANGELOG.md

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
  - [X] `sandbox = false`
- [X] Tested, as applicable:
  - [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413528
base-commit: b76411b241fe9b66a64c663006323d745bbdc1c9
