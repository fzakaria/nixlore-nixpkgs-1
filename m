From: "Yury V. Zaytsev" <yury@shurup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mc: update project links
Date: Sat, 15 Mar 2025 15:15:12 +0000
Message-ID: <390162.patch.ba3115652723@nixpkgs.nixlore.dev>
In-Reply-To: <390162@nixpkgs.nixlore.dev>
References: <390162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390162/commits/ba31156527231a3faca4e9437db1bdb269cc4b55
X-GitHub-Login: zyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/mc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
index 0dd6b8c9418e..5c14489d7d82 100644
--- a/pkgs/applications/file-managers/mc/default.nix
+++ b/pkgs/applications/file-managers/mc/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   version = "4.8.33";
 
   src = fetchurl {
-    url = "https://www.midnight-commander.org/downloads/${pname}-${version}.tar.xz";
+    url = "https://ftp.osuosl.org/pub/midnightcommander/${pname}-${version}.tar.xz";
     hash = "sha256-yuFJ1C+ETlGF2MgdfbOROo+iFMZfhSIAqdiWtGivFkw=";
   };
 
@@ -100,8 +100,8 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "File Manager and User Shell for the GNU Project, known as Midnight Commander";
-    downloadPage = "https://www.midnight-commander.org/downloads/";
-    homepage = "https://www.midnight-commander.org";
+    downloadPage = "https://ftp.osuosl.org/pub/midnightcommander/";
+    homepage = "https://midnight-commander.org";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ sander ];
     platforms = with platforms; linux ++ darwin;
