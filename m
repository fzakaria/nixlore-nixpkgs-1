From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aurral: 3.2.0 -> 3.4.0
Date: Sat, 12 Dec 2026 17:34:12 +0000
Message-ID: <601436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601436
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212173412.-o5P6jVs3pRarggO6G7j70Iji_eRrHXCwGpq9ILmsT8@z>

Updates Aurral to [3.4.0](https://github.com/lklynet/aurral/releases/tag/v3.4.0), superseding #600581. Builds the bundled backend, excludes desktop dependencies, and fixes the remaining generated test executable's shebang.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested:
  - [x] Package build, including unit and integration tests.
  - [x] NixOS VM test (using a package build with package checks disabled; the full package checks passed separately).
  - [ ] Ran nixpkgs-review.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition or significant update.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601436
base-commit: 6f3abe6bc7a94ef3a97a8da369d439f159b14dd3
