From: "ewuuwe" <oswald.xaver@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update version 1.2.0 -> 1.2.1, update license
Date: Fri, 08 Dec 2023 21:34:21 +0000
Message-ID: <272993.patch.26a09d8980b6@nixpkgs.nixlore.dev>
In-Reply-To: <272993@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993/commits/26a09d8980b6f479ea1fc6968c642d1236f76962
X-GitHub-Login: EwuUwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gnome-resources/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/gnome-resources/default.nix b/pkgs/tools/system/gnome-resources/default.nix
index d84403acdf60..083836d275f0 100644
--- a/pkgs/tools/system/gnome-resources/default.nix
+++ b/pkgs/tools/system/gnome-resources/default.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "gnome-resources";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "nokyan";
     repo = "resources";
     rev = "v${version}";
-    hash = "sha256-faZ6MDOu/y4+DX9ObjPyVkxKwmLffMJZ93Adf/t8nxQ=";
+    hash = "sha256-OVz1vsmOtH/5sEuyl2BfDqG2/9D1HGtHA0FtPntKQT0=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/nokyan/resources";
     description = "Monitor your system resources and processes";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     mainProgram = "resources";
     maintainers = with maintainers; [ ewuuwe ];
     platforms = platforms.linux;
