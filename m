From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvchecker: remove with lib
Date: Sat, 15 Feb 2025 01:28:12 +0000
Message-ID: <382186.patch.a2fca55c8a48@nixpkgs.nixlore.dev>
In-Reply-To: <382186@nixpkgs.nixlore.dev>
References: <382186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382186/commits/a2fca55c8a48dc4b35cf5a13781ee8975ff3dc7a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvchecker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index 57f0a7c68240..fbfcd1cd1b66 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -76,11 +76,11 @@ buildPythonPackage rec {
     htmlparser = [ lxml ];
   };
 
-  meta = with lib; {
+  meta = {
     description = "New version checker for software";
     homepage = "https://github.com/lilydjwg/nvchecker";
     changelog = "https://github.com/lilydjwg/nvchecker/releases/tag/v${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
