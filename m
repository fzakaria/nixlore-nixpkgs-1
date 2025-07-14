From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fido2-manage: 0-unstable-2025-06-06 -> 0-unstable-2026-05-22
Date: Mon, 14 Jul 2025 00:55:20 +0000
Message-ID: <424964.patch.07598c5c2959@nixpkgs.nixlore.dev>
In-Reply-To: <424964@nixpkgs.nixlore.dev>
References: <424964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424964/commits/07598c5c295925f5d4c13c1b178252521a122e0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fido2-manage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
index 9cd1a5375c2a..1cd2d1079afe 100644
--- a/pkgs/by-name/fi/fido2-manage/package.nix
+++ b/pkgs/by-name/fi/fido2-manage/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "fido2-manage";
-  version = "0-unstable-2025-06-06";
+  version = "0-unstable-2026-05-22";
 
   src = fetchFromGitHub {
     owner = "token2";
     repo = "fido2-manage";
-    rev = "4fc6a4e0d905dcc2a7bfee70232a0398e9e4b45d";
-    hash = "sha256-olkEUHJ350FIMUlWG37wqSfO2wyYni4CYspwa4lAO5w=";
+    rev = "b0544044da17156ef4a82fd23eca7c7e19c16229";
+    hash = "sha256-ui30gE4Z14rPjzz86kg/KGMyFj/7pK+hhtD/v6K/Svc=";
   };
 
   passthru.updateScript = unstableGitUpdater { };
