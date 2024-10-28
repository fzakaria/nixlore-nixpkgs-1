From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.openusd: add gador as co-maintainer
Date: Mon, 28 Oct 2024 14:31:18 +0000
Message-ID: <351902.patch.e2a21bddefb8@nixpkgs.nixlore.dev>
In-Reply-To: <351902@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902/commits/e2a21bddefb8cbd10710d9dcd4a2293d01325e27
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/openusd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 4af208f98f5e..f44a712aaf80 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -176,6 +176,9 @@ buildPythonPackage rec {
     '';
     homepage = "https://openusd.org/";
     license = lib.licenses.tost;
-    maintainers = with lib.maintainers; [ shaddydc ];
+    maintainers = with lib.maintainers; [
+      shaddydc
+      gador
+    ];
   };
 }
