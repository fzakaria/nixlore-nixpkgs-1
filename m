From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] texlive: 2023.20240114 -> 2023-final
Date: Sat, 16 Mar 2024 15:38:53 +0000
Message-ID: <296453.patch.b6cef43dfde8@nixpkgs.nixlore.dev>
In-Reply-To: <296453@nixpkgs.nixlore.dev>
References: <296453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296453/commits/b6cef43dfde81d1d286729b4c24c5d0824933aa8
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix |    8 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  |  524 ++--
 .../tex/texlive/mtxrun-local-vars.patch       |   91 +
 .../tex/texlive/tlpdb-overrides.nix           |   13 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 2449 ++++++++++-------
 5 files changed, 1768 insertions(+), 1317 deletions(-)
 create mode 100644 pkgs/tools/typesetting/tex/texlive/mtxrun-local-vars.patch

[nixlore: this patch is 579418 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/mtxrun-local-vars.patch b/pkgs/tools/typesetting/tex/texlive/mtxrun-local-vars.patch
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b6cef43dfde81d1d286729b4c24c5d0824933aa8.patch
