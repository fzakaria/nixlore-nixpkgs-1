From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mono: mark cross as broken
Date: Sun, 26 Jan 2025 13:57:07 +0000
Message-ID: <376976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376976
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted x86_64-linux to aarch64-multiplatform, did not work due to host-built cert-sync used at build time.

## Things done

Built `pkgsi686Linux.mono` instead, which worked (really only to confirm the broken condition is correct).

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376976
base-commit: d5d087e0c605f18dc6ea7ef5d0c65dba3bd3f067
