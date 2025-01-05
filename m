From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fontforge: use upstream commit to fix gettext issues
Date: Sun, 05 Jan 2025 01:22:30 +0000
Message-ID: <371027.patch.99802491a3e4@nixpkgs.nixlore.dev>
In-Reply-To: <371027@nixpkgs.nixlore.dev>
References: <371027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371027/commits/99802491a3e45d54ced5eda0309da29aad95d429
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The referenced commit was from a closed and unmerged PR.
---
 pkgs/by-name/fo/fontforge/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index 7cd013033fc5..4bd09bd272e9 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -63,8 +63,9 @@ stdenv.mkDerivation rec {
 
     # Fixes translation compatibility with gettext 0.22
     (fetchpatch {
-      url = "https://github.com/fontforge/fontforge/commit/55d58f87ab1440f628f2071a6f6cc7ef9626c641.patch";
-      hash = "sha256-rkYnKPXA8Ztvh9g0zjG2yTUCPd3lE1uqwvBuEd8+Oyw=";
+      name = "update-translation-compatibility.patch";
+      url = "https://github.com/fontforge/fontforge/commit/642d8a3db6d4bc0e70b429622fdf01ecb09c4c10.patch";
+      hash = "sha256-uO9uEhB64hkVa6O2tJKE8BLFR96m27d8NEN9UikNcvg=";
     })
 
   ];
