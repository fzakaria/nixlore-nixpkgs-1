From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qiskit: 2.6.2 -> 2.6.3
Date: Sat, 12 Dec 2026 10:10:38 +0000
Message-ID: <601233.patch.0d91b52df077@nixpkgs.nixlore.dev>
In-Reply-To: <601233@nixpkgs.nixlore.dev>
References: <601233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601233/commits/0d91b52df077327b98959c4c410f6b1f19a6478b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qiskit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index 0ba9dc47edce..c1dceb74cd88 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qiskit";
-  version = "2.6.2";
+  version = "2.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "qiskit";
     tag = finalAttrs.version;
-    hash = "sha256-yVn1Ds00TxUARjgd2EyboR/bs7RS3m/VtQIfecy41W0=";
+    hash = "sha256-go06TTfiUX4tf6ap7khvC8U/ETX74TrBR5tDKvafd1Y=";
   };
 
   nativeBuildInputs = [
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-pFYtZ2jtc3xJhQsXNExsyM3xPY0e9DrUAe5Y3t0zvJ8=";
+    hash = "sha256-o/eIfpeebgOsje65M9iesAmSIDUqMi82Wd5DkO+D1cs=";
   };
 
   dependencies = [
