From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive: 2023-final -> 2024.20241027
Date: Mon, 28 Oct 2024 01:47:25 +0000
Message-ID: <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
In-Reply-To: <351790@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790/commits/7cd5f8cda00425cd4ed283642f9a297a17a8f6b6
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/texlive/default.nix                 |    6 +-
 pkgs/tools/typesetting/tex/texlive/bin.nix    |   65 +-
 .../tools/typesetting/tex/texlive/default.nix |   41 +-
 .../typesetting/tex/texlive/fixed-hashes.nix  | 1240 ++--
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |    2 +
 .../tex/texlive/tlpdb-overrides.nix           |   34 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 6224 ++++++++++-------
 7 files changed, 4454 insertions(+), 3158 deletions(-)

[nixlore: this patch is 1297359 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7cd5f8cda00425cd4ed283642f9a297a17a8f6b6.patch
