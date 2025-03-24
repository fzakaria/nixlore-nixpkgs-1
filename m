From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] landrun: init at 0.1.15
Date: Mon, 24 Mar 2025 14:54:10 +0000
Message-ID: <392730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392730
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package for https://github.com/Zouuup/landrun

Simple sandboxing solution using the Landlock API.

Fixes #394357

## Things done

- Built on platform(s)
  - [x] x86_64-linux: Both with Linux 6.12 and Linux 6.6 (= installCheckPhase works properly)
  - [ ] aarch64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`): included as `installCheckPhase`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/392730
base-commit: cbf6732eb859396d9ddccbfe466f8f99311003ca
