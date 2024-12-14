From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texlive.tlpdb.nix: change hasRunfiles to default true and omit hashes if not required
Date: Sat, 14 Dec 2024 17:31:37 +0000
Message-ID: <365219.patch.47d39de5a3b1@nixpkgs.nixlore.dev>
In-Reply-To: <365219@nixpkgs.nixlore.dev>
References: <365219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365219/commits/47d39de5a3b170c912c218489fcbf699cc1561f4
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tex/texlive/build-texlive-package.nix     |     4 +-
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |    28 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 13041 +++++-----------
 3 files changed, 4276 insertions(+), 8797 deletions(-)

[nixlore: this patch is 3105511 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/47d39de5a3b170c912c218489fcbf699cc1561f4.patch
