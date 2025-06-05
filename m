From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.xtensor-python: remove with lib
Date: Thu, 05 Jun 2025 18:53:20 +0000
Message-ID: <414307.patch.dd3c23d77999@nixpkgs.nixlore.dev>
In-Reply-To: <414307@nixpkgs.nixlore.dev>
References: <414307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414307/commits/dd3c23d7799980ef4404992dcf18e66584578804
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xtensor-python/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
index 14d063a802d6..e946500d6df3 100644
--- a/pkgs/development/python-modules/xtensor-python/default.nix
+++ b/pkgs/development/python-modules/xtensor-python/default.nix
@@ -39,11 +39,11 @@ toPythonModule (
 
     checkTarget = "xtest";
 
-    meta = with lib; {
+    meta = {
       homepage = "https://github.com/xtensor-stack/xtensor-python";
       description = "Python bindings for the xtensor C++ multi-dimensional array library";
-      license = licenses.bsd3;
-      maintainers = with maintainers; [ lsix ];
+      license = lib.licenses.bsd3;
+      maintainers = with lib.maintainers; [ lsix ];
     };
   })
 )
