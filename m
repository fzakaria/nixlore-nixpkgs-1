From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] parmetis: update homepage
Date: Sat, 04 Jan 2025 18:27:07 +0000
Message-ID: <370930.patch.ecfabc1945c6@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/ecfabc1945c684c6b7509ab571898635d18a2774
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parmetis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index a2289eea3069..8419e81b19f5 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
       recursive-bisection, multilevel k-way, and multi-constraint partitioning
       schemes
     '';
-    homepage = "http://glaros.dtc.umn.edu/gkhome/metis/parmetis/overview";
+    homepage = "https://github.com/KarypisLab/ParMETIS";
     platforms = platforms.all;
     license = licenses.unfree;
     maintainers = [ maintainers.costrouc ];
