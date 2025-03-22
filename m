From: "Taliyah Webb" <taliyahmail@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] xdragon: add taliyahwebb as maintainer
Date: Sat, 22 Mar 2025 18:33:15 +0000
Message-ID: <392171.patch.3fa013536773@nixpkgs.nixlore.dev>
In-Reply-To: <392171@nixpkgs.nixlore.dev>
References: <392171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392171/commits/3fa013536773bf3a9db64579a8175df56b20b50c
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdragon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xdragon/default.nix b/pkgs/tools/X11/xdragon/default.nix
index 9fa790b2048b..f501d3a5380d 100644
--- a/pkgs/tools/X11/xdragon/default.nix
+++ b/pkgs/tools/X11/xdragon/default.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple drag-and-drop source/sink for X or Wayland (called dragon in upstream)";
     homepage = "https://github.com/mwh/dragon";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ das_j ];
+    maintainers = with maintainers; [
+      das_j
+      taliyahwebb
+    ];
     mainProgram = "xdragon";
   };
 })
