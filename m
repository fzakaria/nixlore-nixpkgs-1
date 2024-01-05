From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/kl/klocalizer/package.nix
Date: Fri, 05 Jan 2024 17:42:55 +0000
Message-ID: <278970.patch.521ee3497d1b@nixpkgs.nixlore.dev>
In-Reply-To: <278970@nixpkgs.nixlore.dev>
References: <278970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278970/commits/521ee3497d1b65a7ecd90127cb60ba20898de5d4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/kl/klocalizer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kl/klocalizer/package.nix b/pkgs/by-name/kl/klocalizer/package.nix
index 893318740d64..12421a6f524f 100644
--- a/pkgs/by-name/kl/klocalizer/package.nix
+++ b/pkgs/by-name/kl/klocalizer/package.nix
@@ -33,7 +33,7 @@ python3Packages.buildPythonPackage {
 
   meta = {
     description = "Linux Kconfig constraint SAT/SMT solver";
-    license = [ lib.licenses.gpl2 ];
+    license = [ lib.licenses.gpl2Plus ];
     mainProgram = "klocalizer";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     homepage = "https://github.com/paulgazz/kmax";
