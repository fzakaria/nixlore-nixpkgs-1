From: "brokenpip3" <brokenpip3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuir: Add brokenpip3 as maintainer
Date: Fri, 30 Aug 2024 08:00:02 +0000
Message-ID: <338353.patch.c98ab14e32d8@nixpkgs.nixlore.dev>
In-Reply-To: <338353@nixpkgs.nixlore.dev>
References: <338353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338353/commits/c98ab14e32d8e43c7dad7dcc14425307e892afd9
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tuir/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/tuir/default.nix b/pkgs/applications/misc/tuir/default.nix
index 80e7682df340..3cc36bf8ae3c 100644
--- a/pkgs/applications/misc/tuir/default.nix
+++ b/pkgs/applications/misc/tuir/default.nix
@@ -28,6 +28,6 @@ buildPythonApplication rec {
     mainProgram = "tuir";
     homepage = "https://gitlab.com/Chocimier/tuir";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne matthiasbeyer ];
+    maintainers = with maintainers; [ Br1ght0ne matthiasbeyer brokenpip3 ];
   };
 }
