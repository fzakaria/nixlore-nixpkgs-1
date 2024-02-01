From: "Lukas Kohler" <lux@ontheblueplanet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/science/medicine/aliza/default.nix
Date: Thu, 01 Feb 2024 22:44:03 +0000
Message-ID: <285657.patch.d616da97ea2d@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657/commits/d616da97ea2d92a94773804d202244cf7a930627
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/applications/science/medicine/aliza/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/medicine/aliza/default.nix b/pkgs/applications/science/medicine/aliza/default.nix
index 5b8368e94d6a..e2af3484d97c 100644
--- a/pkgs/applications/science/medicine/aliza/default.nix
+++ b/pkgs/applications/science/medicine/aliza/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "Aliza MS DICOM Viewer";
+    description = "A DICOM Viewer";
     homepage = "https://www.aliza-dicom-viewer.com/";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ lux ];
