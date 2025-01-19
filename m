From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lix_2_92: init at 2.92.0
Date: Sun, 19 Jan 2025 11:44:59 +0000
Message-ID: <375030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings the required stuff to package Lix 2.92 in Nixpkgs.

https://lix.systems/blog/2025-01-18-lix-2.92-release/

If you want to review this PR, to make it easier on authors, please get involved in Lix release management and do not mindlessly nixpkgs-review or comment on things you do not necessarily understand.

## Lix release management QA list

- [x] Build on 4 platforms
- [x] Build with debuginfo
- [x] Verify that manual is present
- [x] Verify that lix-doc is working as intended
- [x] Cross from x86_64 → aarch64
- [x] Cross from x86_64 → riscv64
- [x] Cross from x86_64 → armv7l
- [x] Cross from aarch64 → x86_64 (not mandatory)
- [ ] Static builds on x86_64-linux, aarch64-linux, aarch64-darwin: :red_circle: — broken!
- [x] Perform closure checks and verify that no unnecessary dependencies are included: Lix 2.92 got to 17MB (+2MB increase, mostly due to the Nix binary itself growing of 400 KB).
- [x] Ensure that previous versions did not explode in size neither in functionality:  all good (15MB).
- [x] Run various NixOS VM smoke tests: nixosTests.misc, etc. with Lix:
   - [x] Misc test (aarch64 & x86_64)
   - [x] Installer test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/375030
base-commit: 996e221e9c18af1d530b03439d33318ce8d8dcdb
