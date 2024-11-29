From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffpdf: fix homepage path typo in meta
Date: Fri, 29 Nov 2024 10:30:40 +0000
Message-ID: <360100.patch.f33a2901aa0d@nixpkgs.nixlore.dev>
In-Reply-To: <360100@nixpkgs.nixlore.dev>
References: <360100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360100/commits/f33a2901aa0dd22844024632300faa3974f6c0a1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 179f72ed4d72064612ae000ce5f045cdedcadde8)
---
 pkgs/applications/misc/diffpdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/diffpdf/default.nix b/pkgs/applications/misc/diffpdf/default.nix
index 98f85807806d..41265e61cfc3 100644
--- a/pkgs/applications/misc/diffpdf/default.nix
+++ b/pkgs/applications/misc/diffpdf/default.nix
@@ -49,7 +49,7 @@ mkDerivation rec {
     '';
 
   meta = {
-    homepage = "http://www.qtrac.eu/diffpdfc.html";
+    homepage = "http://www.qtrac.eu/diffpdf.html";
     description = "Tool for diffing pdf files visually or textually";
     mainProgram = "diffpdf";
     license = lib.licenses.gpl2Plus;
