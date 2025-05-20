From: "Golbinex" <2061409-Golbinex@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devede: add baksa to maintainer list
Date: Tue, 20 May 2025 11:08:08 +0000
Message-ID: <409034.patch.d1dc183171de@nixpkgs.nixlore.dev>
In-Reply-To: <409034@nixpkgs.nixlore.dev>
References: <409034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409034/commits/d1dc183171de0ba5a2b6c8245b3e89f05883930c
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devede/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/devede/package.nix b/pkgs/by-name/de/devede/package.nix
index 54f422ed4a7d..ff922648b855 100644
--- a/pkgs/by-name/de/devede/package.nix
+++ b/pkgs/by-name/de/devede/package.nix
@@ -73,6 +73,9 @@ buildPythonApplication rec {
     description = "DVD Creator for Linux";
     homepage = "https://www.rastersoft.com/programas/devede.html";
     license = licenses.gpl3;
-    maintainers = [ maintainers.bdimcheff ];
+    maintainers = [
+      maintainers.bdimcheff
+      maintainers.baksa
+    ];
   };
 }
