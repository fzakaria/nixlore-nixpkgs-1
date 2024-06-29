From: "Martin Wimpress" <304639+flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/applications/virtualization/quickgui/default.nix
Date: Sat, 29 Jun 2024 14:02:12 +0000
Message-ID: <323381.patch.fb0d13719a7d@nixpkgs.nixlore.dev>
In-Reply-To: <323381@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381/commits/fb0d13719a7de01b38a2af8b8ef14822b867ecd1
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/virtualization/quickgui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
index ff35aa586fde..a607bd146428 100644
--- a/pkgs/applications/virtualization/quickgui/default.nix
+++ b/pkgs/applications/virtualization/quickgui/default.nix
@@ -47,7 +47,7 @@ flutter.buildFlutterApplication rec {
   ];
 
   meta = with lib; {
-    description = "An elegant virtual machine manager for the desktop";
+    description = "Elegant virtual machine manager for the desktop";
     homepage = "https://github.com/quickemu-project/quickgui";
     changelog = "https://github.com/quickemu-project/quickgui/releases/";
     license = licenses.mit;
