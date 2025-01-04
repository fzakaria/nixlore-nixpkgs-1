From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] nullidentdmod: update homepage
Date: Sat, 04 Jan 2025 18:27:18 +0000
Message-ID: <370930.patch.ba3f5d428a32@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/ba3f5d428a32fceeb191a50786bf4b690677ac4e
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nullidentdmod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nullidentdmod/package.nix b/pkgs/by-name/nu/nullidentdmod/package.nix
index 347319f6016c..fb7782df00ee 100644
--- a/pkgs/by-name/nu/nullidentdmod/package.nix
+++ b/pkgs/by-name/nu/nullidentdmod/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "1.3";
 
   src = fetchFromGitHub {
-    owner = "Acidhub";
+    owner = "Ranthrall";
     repo = "nullidentdmod";
     rev = "v${version}";
     sha256 = "1ahwm5pyidc6m07rh5ls2lc25kafrj233nnbcybprgl7bqdq1b0k";
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     description = "Simple identd that just replies with a random string or customized userid";
     mainProgram = "nullidentdmod";
     license = licenses.gpl2Plus;
-    homepage = "http://acidhub.click/NullidentdMod";
+    homepage = "https://github.com/Ranthrall/nullidentdmod";
     maintainers = with maintainers; [ das_j ];
     platforms = platforms.linux; # Must be run by systemd
   };
