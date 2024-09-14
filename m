From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fix formatting
Date: Sat, 14 Sep 2024 22:42:52 +0000
Message-ID: <341928.patch.265b4f59de36@nixpkgs.nixlore.dev>
In-Reply-To: <341928@nixpkgs.nixlore.dev>
References: <341928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341928/commits/265b4f59de3667b520d6e4fd2c876f327f3e3193
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/permchain/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/permchain/default.nix b/pkgs/development/python-modules/permchain/default.nix
index ad6f22dbfcfc..1e959be1cf97 100644
--- a/pkgs/development/python-modules/permchain/default.nix
+++ b/pkgs/development/python-modules/permchain/default.nix
@@ -31,7 +31,10 @@ buildPythonPackage rec {
   meta = {
     description = "Permchain";
     homepage = "https://pypi.org/project/permchain";
-    license = with lib.licenses; [ elastic20 mit ];
-    maintainers = with lib.maintainers; [ ];
+    license = with lib.licenses; [
+      elastic20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ happysalada ];
   };
 }
