From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prusa-slicer: fix build with GCC 14 and strictDeps
Date: Mon, 25 Nov 2024 19:26:52 +0000
Message-ID: <359083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359083
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 14 is in staging and will break the package otherwise.

Upstream: https://github.com/prusa3d/PrusaSlicer/pull/13630

ref. #178468

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/359083
base-commit: 07bee95ee07a34457b3a2ed4c1a96af6aad54069
