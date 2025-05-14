From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-24.11] tbb_2021_11_0: fix static builds
Date: Wed, 14 May 2025 01:16:42 +0000
Message-ID: <406905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406905
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a backport of the fixes for `tbb_2021_11_0` for static builds which resolve https://github.com/NixOS/nix/issues/13160

The commits included are from the PRs:

- https://github.com/NixOS/nixpkgs/pull/405670
- https://github.com/NixOS/nixpkgs/pull/406814

---
GitHub: https://github.com/NixOS/nixpkgs/pull/406905
base-commit: 09b35c919d51bc292d9de1351296b609b2dd0a6f
