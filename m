From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] gaphor: 2.8.2 -> 2.26.0 Fix syntax issue
Date: Sun, 02 Jun 2024 14:59:51 +0000
Message-ID: <316688.patch.23669834fbbc@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688/commits/23669834fbbc51a8377fce27384112cf174434d2
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/better-exceptions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
index 649bcf721fc1..64519b619ed6 100644
--- a/pkgs/development/python-modules/better-exceptions/default.nix
+++ b/pkgs/development/python-modules/better-exceptions/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Pretty and more helpful exceptions in Python, automatically.";
     homepage = "https://github.com/qix-/better-exceptions";
     license = lib.licenses.mit;
-    maintainers = lib.maintainers.alex-nt;
+    maintainers = [ lib.maintainers.alex-nt ];
   };
 }
