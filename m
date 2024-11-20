From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 20 Nov 2024 16:19:08 +0000
Message-ID: <357592.patch.de09dd216dd3@nixpkgs.nixlore.dev>
In-Reply-To: <357592@nixpkgs.nixlore.dev>
References: <357592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357592/commits/de09dd216dd34c7368f7af02d0cd997a32b4ea30
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/development/python-modules/doubles/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/doubles/default.nix b/pkgs/development/python-modules/doubles/default.nix
index 9b6fb89c69ba..09f2e2d7533b 100644
--- a/pkgs/development/python-modules/doubles/default.nix
+++ b/pkgs/development/python-modules/doubles/default.nix
@@ -56,10 +56,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "doubles" ];
 
-  meta = with lib; {
+  meta = {
     description = "Test doubles for Python";
     homepage = "https://github.com/uber/doubles";
-    license = licenses.mit;
-    maintainers = with maintainers; [ b-rodrigues ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ b-rodrigues ];
   };
 }
