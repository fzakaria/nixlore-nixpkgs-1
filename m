From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.dtschema: Add dramforever to maintainers
Date: Wed, 18 Jun 2025 05:55:12 +0000
Message-ID: <417747.patch.c9e65ce33518@nixpkgs.nixlore.dev>
In-Reply-To: <417747@nixpkgs.nixlore.dev>
References: <417747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417747/commits/c9e65ce3351847e94333ddc56b1b4f420bb043b7
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dtschema/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index 0550c0f481f5..e696414704fb 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -52,7 +52,10 @@ buildPythonPackage rec {
       bsd2 # or
       gpl2Only
     ];
-    maintainers = with maintainers; [ sorki ];
+    maintainers = with maintainers; [
+      sorki
+      dramforever
+    ];
 
     broken = (
       # Library not loaded: @rpath/libfdt.1.dylib
