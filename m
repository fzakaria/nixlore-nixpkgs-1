From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simp1e-cursors: 20221103.2 -> 20250223
Date: Thu, 15 May 2025 19:16:24 +0000
Message-ID: <407436.patch.2a197c435059@nixpkgs.nixlore.dev>
In-Reply-To: <407436@nixpkgs.nixlore.dev>
References: <407436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407436/commits/2a197c435059218bd08180d29a2a0b097b664916
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simp1e-cursors/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simp1e-cursors/package.nix b/pkgs/by-name/si/simp1e-cursors/package.nix
index 394f362cd562..8de23ffe963a 100644
--- a/pkgs/by-name/si/simp1e-cursors/package.nix
+++ b/pkgs/by-name/si/simp1e-cursors/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "simp1e-cursors";
-  version = "20221103.2";
+  version = "20250223";
 
   src = fetchFromGitLab {
     owner = "cursors";
     repo = "simp1e";
-    rev = version;
-    hash = "sha256-3DCF6TwxWwYK5pF2Ykr3OwF76H7J03vLNZch/XoZZZk=";
+    tag = version;
+    hash = "sha256-mNuGjpNZCaOlGLkHez4pFMPdCCbSoYQx1HTs7BI0DJA=";
     fetchSubmodules = true;
   };
 
@@ -42,6 +42,7 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "Aesthetic cursor theme for Linux desktops";
     homepage = "https://gitlab.com/cursors/simp1e";
+    changelog = "https://gitlab.com/cursors/simp1e/-/tags/${version}";
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ natto1784 ];
