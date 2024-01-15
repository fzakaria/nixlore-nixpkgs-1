From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] texlive: 2022-final -> 2023.20240114
Date: Mon, 15 Jan 2024 02:24:28 +0000
Message-ID: <281054.patch.253025b3706e@nixpkgs.nixlore.dev>
In-Reply-To: <281054@nixpkgs.nixlore.dev>
References: <281054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281054/commits/253025b3706e060d84fa726a5507986af2486d56
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: apfelkuchen06 <apfelkuchen@hrnz.li>
---
 pkgs/test/texlive/default.nix                 |   21 +-
 .../typesetting/tex/texlive/UPGRADING.md      |    7 +
 pkgs/tools/typesetting/tex/texlive/bin.nix    |  107 +-
 .../typesetting/tex/texlive/build-tex-env.nix |   36 +-
 .../tex/texlive/build-texlive-package.nix     |    2 +-
 .../tools/typesetting/tex/texlive/default.nix |   38 +-
 .../tex/texlive/fix-implicit-int.patch        |   22 -
 .../typesetting/tex/texlive/fixed-hashes.nix  | 1596 ++--
 .../tex/texlive/make-bin-containers.sh        |    8 +-
 .../tex/texlive/tlpdb-overrides.nix           |   47 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 7820 ++++++++++-------
 11 files changed, 5582 insertions(+), 4122 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/tex/texlive/fix-implicit-int.patch

[nixlore: this patch is 1503810 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fix-implicit-int.patch b/pkgs/tools/typesetting/tex/texlive/fix-implicit-int.patch
diff --git a/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/make-bin-containers.sh b/pkgs/tools/typesetting/tex/texlive/make-bin-containers.sh
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/253025b3706e060d84fa726a5507986af2486d56.patch
