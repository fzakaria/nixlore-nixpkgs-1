From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supermariowar: 2023-unstable-2024-09-21 -> 2023-unstable-2024-10-02
Date: Sun, 06 Oct 2024 18:43:12 +0000
Message-ID: <346919.patch.e40b2699c5ad@nixpkgs.nixlore.dev>
In-Reply-To: <346919@nixpkgs.nixlore.dev>
References: <346919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346919/commits/e40b2699c5ad3ebb352deb70e8efe76a33ecbb87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermariowar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
index 4199d48469e4..c8bd8083d342 100644
--- a/pkgs/by-name/su/supermariowar/package.nix
+++ b/pkgs/by-name/su/supermariowar/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "supermariowar";
-  version = "2023-unstable-2024-09-21";
+  version = "2023-unstable-2024-10-02";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "supermariowar";
-    rev = "7e7ebe39cadba5d0bd9d7e87a08264332c2f1f12";
-    hash = "sha256-kBwaqw0GZvLWE5GqgfieLRU4s8wYFtTZyl1MgwWGbMc=";
+    rev = "ac20dd45e2065d82fae4f4233f0bfe75cf16d3e2";
+    hash = "sha256-NOrHr3WkSXyDuy6nQEFa/ugJ7Cx8qyhldFH3fXXNTwE=";
     fetchSubmodules = true;
   };
 
