From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3: fix tests with strictDeps
Date: Sun, 12 Jan 2025 11:51:15 +0000
Message-ID: <373157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373157
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Put executables used for tests in the correct input. ref. #178468

Failing log previously https://paste.fliegendewurst.eu/9t1A1d.log

Diff noise due to https://github.com/NixOS/nixfmt/issues/228

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373157
base-commit: b0324b6d20c40dd1003a23ac755bc399eb5d50f8
