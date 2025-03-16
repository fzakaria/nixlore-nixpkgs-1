From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: 2024-20241027 -> 2024-final
Date: Sun, 16 Mar 2025 21:16:58 +0000
Message-ID: <390498.patch.acc137d81e3a@nixpkgs.nixlore.dev>
In-Reply-To: <390498@nixpkgs.nixlore.dev>
References: <390498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390498/commits/acc137d81e3a6d099af71eea0c8fbb436fb36d6c
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/texlive/default.nix                 |    5 +
 pkgs/tools/typesetting/tex/texlive/bin.nix    |   15 +-
 .../tools/typesetting/tex/texlive/default.nix |   22 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  | 1010 ++--
 .../tex/texlive/tlpdb-overrides.nix           |   49 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 4612 ++++++++++-------
 6 files changed, 3217 insertions(+), 2496 deletions(-)

[nixlore: this patch is 1042207 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/acc137d81e3a6d099af71eea0c8fbb436fb36d6c.patch
