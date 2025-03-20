From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [24.11] libblake3: 1.5.5 -> 1.7.0
Date: Thu, 20 Mar 2025 00:45:24 +0000
Message-ID: <391418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391418
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a backport of `libblake3` version `1.7.0` to release `24.11` from https://github.com/NixOS/nixpkgs/pull/390458

This PR depends on another backport PR for `tbb_2022_0`: https://github.com/NixOS/nixpkgs/pull/391413

The backport is needed for https://github.com/NixOS/nix/pull/12676

@Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391418
base-commit: 047a0c236abc3ede0d1500e80c02e16aa9ac81a4
